--[[
    TSB PREMIUM RGB MENU DESIGN
    Delta Executor Compatible
    Game: The Strongest Battlegrounds
    Key: Zrompik
--]]

-- ==================== SERVICES ====================
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local ParentGui = (gethui and gethui()) or CoreGui

-- ==================== STATE ====================
local State = {
    MenuOpen = false,
    Minimized = false,
    Position = UDim2.new(0.5, -200, 0.5, -250),
    Toggles = {},
    ActiveTab = "Combat",
}

-- ==================== UTILS ====================
local function Create(class, props)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then
            obj[k] = v
        end
    end
    if props and props.Parent then
        obj.Parent = props.Parent
    end
    return obj
end

local function Tween(obj, time, props, style, dir)
    local info = TweenInfo.new(time or 0.25, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
    local t = TweenService:Create(obj, info, props)
    t:Play()
    return t
end

-- ==================== RGB COLOR GENERATOR ====================
local function RGBColor(offset, speed)
    offset = offset or 0
    speed = speed or 1
    local t = tick() * speed + offset
    return Color3.fromHSV((t * 0.15) % 1, 1, 1)
end

local function HSVToUDim2Gradient(offset, speed)
    offset = offset or 0
    speed = speed or 1
    local base = (tick() * speed * 0.15 + offset) % 1
    local c1 = ColorSequenceKeypoint.new(0, Color3.fromHSV(base, 1, 1))
    local c2 = ColorSequenceKeypoint.new(0.33, Color3.fromHSV((base+0.33)%1, 1, 1))
    local c3 = ColorSequenceKeypoint.new(0.66, Color3.fromHSV((base+0.66)%1, 1, 1))
    local c4 = ColorSequenceKeypoint.new(1, Color3.fromHSV(base, 1, 1))
    return ColorSequence.new({c1, c2, c3, c4})
end

-- ==================== SOUND ====================
local function PlayClick()
    local s = Instance.new("Sound")
    s.SoundId = "rbxassetid://6014261993"
    s.Volume = 0.5
    s.PlaybackSpeed = 1.2
    s.Parent = ParentGui
    s:Play()
    task.delay(1, function() s:Destroy() end)
end

-- ==================== SPLASH SCREEN ====================
local Splash = Create("ScreenGui", {
    Name = "TSBSplash",
    Parent = ParentGui,
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

local SplashBg = Create("Frame", {
    Parent = Splash,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
})

local SplashGlow = Create("ImageLabel", {
    Parent = SplashBg,
    Size = UDim2.new(0, 400, 0, 400),
    Position = UDim2.new(0.5, -200, 0.5, -200),
    BackgroundTransparency = 1,
    Image = "rbxassetid://5028857472",
    ImageColor3 = RGBColor(0, 1),
    ImageTransparency = 0.3,
})

local SplashTitle = Create("TextLabel", {
    Parent = SplashBg,
    Size = UDim2.new(0, 500, 0, 60),
    Position = UDim2.new(0.5, -250, 0.5, -60),
    BackgroundTransparency = 1,
    Text = "TSB PREMIUM",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    TextScaled = true,
    TextTransparency = 1,
})

local SplashSub = Create("TextLabel", {
    Parent = SplashBg,
    Size = UDim2.new(0, 400, 0, 30),
    Position = UDim2.new(0.5, -200, 0.5, 10),
    BackgroundTransparency = 1,
    Text = "Loading...",
    TextColor3 = Color3.fromRGB(200, 200, 200),
    Font = Enum.Font.Gotham,
    TextScaled = true,
    TextTransparency = 1,
})

local ProgressBg = Create("Frame", {
    Parent = SplashBg,
    Size = UDim2.new(0, 400, 0, 8),
    Position = UDim2.new(0.5, -200, 0.5, 70),
    BackgroundColor3 = Color3.fromRGB(30, 30, 30),
    BorderSizePixel = 0,
    ClipsDescendants = true,
})

Create("UICorner", {Parent = ProgressBg, CornerRadius = UDim.new(1, 0)})

local ProgressFill = Create("Frame", {
    Parent = ProgressBg,
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
})

Create("UICorner", {Parent = ProgressFill, CornerRadius = UDim.new(1, 0)})

local Grad = Create("UIGradient", {Parent = ProgressFill})
Grad.Color = HSVToUDim2Gradient(0)

task.spawn(function()
    Tween(SplashTitle, 0.6, {TextTransparency = 0})
    task.wait(0.3)
    Tween(SplashSub, 0.6, {TextTransparency = 0})
    task.wait(0.2)
    local startT = tick()
    local dur = 2.5
    while tick() - startT < dur do
        local p = (tick() - startT) / dur
        ProgressFill.Size = UDim2.new(math.min(p, 1), 0, 1, 0)
        Grad.Color = HSVToUDim2Gradient(0)
        SplashGlow.ImageColor3 = RGBColor(0, 1)
        task.wait(0.03)
    end
    task.wait(0.3)
    Tween(SplashSub, 0.4, {Text = "Welcome!"})
    task.wait(0.5)
    Tween(SplashBg, 0.5, {BackgroundTransparency = 1})
    Tween(SplashTitle, 0.5, {TextTransparency = 1})
    Tween(SplashSub, 0.5, {TextTransparency = 1})
    Tween(ProgressBg, 0.5, {BackgroundTransparency = 1})
    Tween(SplashGlow, 0.5, {ImageTransparency = 1})
    task.wait(0.6)
    Splash:Destroy()
end)

-- ==================== FLOATING BUTTON ====================
local FloatBtn = Create("TextButton", {
    Name = "TSBFloatButton",
    Parent = ParentGui,
    Size = UDim2.new(0, 60, 0, 60),
    Position = UDim2.new(0, 30, 0.5, -30),
    BackgroundColor3 = Color3.fromRGB(20, 20, 20),
    Text = "",
    AutoButtonColor = false,
    BorderSizePixel = 0,
    ZIndex = 100,
})

Create("UICorner", {Parent = FloatBtn, CornerRadius = UDim.new(1, 0)})

local FloatStroke = Create("UIStroke", {
    Parent = FloatBtn,
    Thickness = 3,
    Color = RGBColor(0, 1),
})

local FloatGrad = Create("UIGradient", {Parent = FloatBtn})
FloatGrad.Color = HSVToUDim2Gradient(0)

local FloatLabel = Create("TextLabel", {
    Parent = FloatBtn,
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Text = "Z",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    TextScaled = true,
    TextStrokeTransparency = 0,
})
Create("UICorner", {Parent = FloatLabel, CornerRadius = UDim.new(1, 0)})
Create("UIPadding", {Parent = FloatLabel, PaddingTop = UDim.new(0.2, 0), PaddingBottom = UDim.new(0.2, 0), PaddingLeft = UDim.new(0.2, 0), PaddingRight = UDim.new(0.2, 0)})

-- ==================== MAIN MENU ====================
local MainMenu = Create("Frame", {
    Name = "TSBMainMenu",
    Parent = ParentGui,
    Size = UDim2.new(0, 600, 0, 480),
    Position = State.Position,
    BackgroundColor3 = Color3.fromRGB(15, 15, 18),
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 50,
    ClipsDescendants = true,
})

Create("UICorner", {Parent = MainMenu, CornerRadius = UDim.new(0, 22)})

local MainStroke = Create("UIStroke", {
    Parent = MainMenu,
    Thickness = 3,
    Color = Color3.fromRGB(255, 255, 255),
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
})
local MainGrad = Create("UIGradient", {Parent = MainStroke})
MainGrad.Color = HSVToUDim2Gradient(0)

-- Neon glow
local GlowImg = Create("ImageLabel", {
    Parent = MainMenu,
    Size = UDim2.new(1, 40, 1, 40),
    Position = UDim2.new(0, -20, 0, -20),
    BackgroundTransparency = 1,
    Image = "rbxassetid://5028857472",
    ImageColor3 = RGBColor(0, 1),
    ImageTransparency = 0.5,
    ZIndex = 0,
})

-- Glass overlay
local Glass = Create("Frame", {
    Parent = MainMenu,
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.96,
    BorderSizePixel = 0,
    ZIndex = 1,
})
Create("UICorner", {Parent = Glass, CornerRadius = UDim.new(0, 22)})

-- ==================== HEADER ====================
local Header = Create("Frame", {
    Parent = MainMenu,
    Size = UDim2.new(1, 0, 0, 56),
    BackgroundTransparency = 1,
    ZIndex = 5,
})

Create("TextLabel", {
    Parent = Header,
    Size = UDim2.new(0, 300, 1, 0),
    Position = UDim2.new(0, 20, 0, 0),
    BackgroundTransparency = 1,
    Text = "TSB PREMIUM",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBlack,
    TextSize = 22,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6,
})

-- Minimize button
local MinBtn = Create("TextButton", {
    Parent = Header,
    Size = UDim2.new(0, 34, 0, 34),
    Position = UDim2.new(1, -88, 0.5, -17),
    BackgroundColor3 = Color3.fromRGB(40, 40, 45),
    Text = "–",
    TextColor3 = Color3.fromRGB(255, 200, 80),
    Font = Enum.Font.GothamBold,
    TextSize = 22,
    AutoButtonColor = false,
    ZIndex = 6,
})
Create("UICorner", {Parent = MinBtn, CornerRadius = UDim.new(1, 0)})

-- Close button
local CloseBtn = Create("TextButton", {
    Parent = Header,
    Size = UDim2.new(0, 34, 0, 34),
    Position = UDim2.new(1, -46, 0.5, -17),
    BackgroundColor3 = Color3.fromRGB(40, 40, 45),
    Text = "×",
    TextColor3 = Color3.fromRGB(255, 80, 80),
    Font = Enum.Font.GothamBold,
    TextSize = 24,
    AutoButtonColor = false,
    ZIndex = 6,
})
Create("UICorner", {Parent = CloseBtn, CornerRadius = UDim.new(1, 0)})

-- ==================== TABS ====================
local TabsData = {
    {Name = "Combat", Icon = "⚔️"},
    {Name = "Auto Skills", Icon = "✨"},
    {Name = "Combos", Icon = "🥊"},
    {Name = "Target Settings", Icon = "🎯"},
    {Name = "Visuals", Icon = "👁️"},
    {Name = "Settings", Icon = "⚙️"},
}

local TabsBar = Create("Frame", {
    Parent = MainMenu,
    Size = UDim2.new(0, 150, 1, -130),
    Position = UDim2.new(0, 15, 0, 66),
    BackgroundTransparency = 1,
    ZIndex = 5,
})

local ContentPanel = Create("Frame", {
    Parent = MainMenu,
    Size = UDim2.new(1, -190, 1, -130),
    Position = UDim2.new(0, 175, 0, 66),
    BackgroundColor3 = Color3.fromRGB(25, 25, 30),
    BorderSizePixel = 0,
    ZIndex = 5,
    ClipsDescendants = true,
})
Create("UICorner", {Parent = ContentPanel, CornerRadius = UDim.new(0, 14)})

local ContentScroll = Create("ScrollingFrame", {
    Parent = ContentPanel,
    Size = UDim2.new(1, -20, 1, -20),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = Color3.fromRGB(255, 100, 200),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ZIndex = 6,
})
Create("UIListLayout", {
    Parent = ContentScroll,
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
})
Create("UIPadding", {Parent = ContentScroll, PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 20)})

-- ==================== FEATURE DEFINITIONS ====================
local Features = {
    Combat = {
        {Name = "Auto Block", Icon = "🛡️", Key = "AutoBlock"},
        {Name = "Auto Parry", Icon = "⚡", Key = "AutoParry"},
        {Name = "Auto Attack", Icon = "⚔️", Key = "AutoAttack"},
        {Name = "Auto Dash", Icon = "💨", Key = "AutoDash"},
        {Name = "Infinite Combo", Icon = "🔥", Key = "InfiniteCombo"},
    },
    ["Auto Skills"] = {
        {Name = "Auto Dash Key", Icon = "🚀", Key = "AutoDashKey"},
        {Name = "Auto M1", Icon = "👊", Key = "AutoM1"},
        {Name = "Auto Skill 1", Icon = "💥", Key = "AutoS1"},
        {Name = "Auto Skill 2", Icon = "🌟", Key = "AutoS2"},
        {Name = "Auto Ultimate", Icon = "☄️", Key = "AutoUlt"},
    },
    Combos = {
        {Name = "Auto Combo", Icon = "🌀", Key = "AutoCombo"},
        {Name = "Combo Starter", Icon = "🥊", Key = "ComboStarter"},
        {Name = "Fast Combo", Icon = "⚡", Key = "FastCombo"},
        {Name = "Skill Combo", Icon = "🔥", Key = "SkillCombo"},
    },
    ["Target Settings"] = {
        {Name = "Target Players", Icon = "👥", Key = "TargetPlayers"},
        {Name = "Target NPCs", Icon = "🤖", Key = "TargetNPCs"},
        {Name = "Lock Target", Icon = "🔒", Key = "LockTarget"},
        {Name = "Low HP Priority", Icon = "❤️", Key = "LowHP"},
    },
    Visuals = {
        {Name = "ESP Boxes", Icon = "📦", Key = "ESPBoxes"},
        {Name = "Health Bars", Icon = "🩹", Key = "HealthBars"},
        {Name = "Tracers", Icon = "📈", Key = "Tracers"},
        {Name = "Name Tags", Icon = "🏷️", Key = "NameTags"},
    },
    Settings = {
        {Name = "Anti Lag", Icon = "🌊", Key = "AntiLag"},
        {Name = "Kill Effects", Icon = "💫", Key = "KillEffects"},
        {Name = "Low Graphics", Icon = "🎨", Key = "LowGraphics"},
        {Name = "Notifications", Icon = "🔔", Key = "Notifications"},
    },
}

-- ==================== TAB BUTTONS ====================
local TabButtons = {}
local PageFrames = {}

local function ShowTab(name)
    State.ActiveTab = name
    for tabName, frame in pairs(PageFrames) do
        frame.Visible = (tabName == name)
    end
    for tabName, btn in pairs(TabButtons) do
        if tabName == name then
            Tween(btn, 0.2, {BackgroundColor3 = Color3.fromRGB(60, 60, 70)})
            btn.UIStroke.Color = Color3.fromRGB(255, 255, 255)
            btn.UIStroke.Thickness = 2
        else
            Tween(btn, 0.2, {BackgroundColor3 = Color3.fromRGB(30, 30, 35)})
            btn.UIStroke.Color = Color3.fromRGB(60, 60, 70)
            btn.UIStroke.Thickness = 1
        end
    end
end

for i, tab in ipairs(TabsData) do
    local btn = Create("TextButton", {
        Parent = TabsBar,
        Size = UDim2.new(1, 0, 0, 52),
        Position = UDim2.new(0, 0, 0, (i-1) * 60),
        BackgroundColor3 = Color3.fromRGB(30, 30, 35),
        Text = "",
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ZIndex = 6,
    })
    Create("UICorner", {Parent = btn, CornerRadius = UDim.new(0, 10)})
    local st = Create("UIStroke", {
        Parent = btn,
        Color = Color3.fromRGB(60, 60, 70),
        Thickness = 1,
    })
    btn.UIStroke = st

    Create("TextLabel", {
        Parent = btn,
        Size = UDim2.new(0, 40, 1, 0),
        Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1,
        Text = tab.Icon,
        TextSize = 22,
        ZIndex = 7,
    })
    Create("TextLabel", {
        Parent = btn,
        Size = UDim2.new(1, -50, 1, 0),
        Position = UDim2.new(0, 48, 0, 0),
        BackgroundTransparency = 1,
        Text = tab.Name,
        TextColor3 = Color3.fromRGB(240, 240, 240),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 7,
    })

    btn.MouseButton1Click:Connect(function()
        PlayClick()
        ShowTab(tab.Name)
    end)

    TabButtons[tab.Name] = btn
end

-- ==================== PAGES ====================
local function MakeToggleRow(parent, feature)
    local row = Create("Frame", {
        Parent = parent,
        Size = UDim2.new(1, -40, 0, 62),
        BackgroundColor3 = Color3.fromRGB(35, 35, 42),
        BorderSizePixel = 0,
        ZIndex = 7,
    })
    Create("UICorner", {Parent = row, CornerRadius = UDim.new(0, 10)})
    Create("UIStroke", {
        Parent = row,
        Color = Color3.fromRGB(70, 70, 80),
        Thickness = 1,
    })

    Create("TextLabel", {
        Parent = row,
        Size = UDim2.new(0, 34, 1, 0),
        Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1,
        Text = feature.Icon,
        TextSize = 22,
        ZIndex = 8,
    })
    Create("TextLabel", {
        Parent = row,
        Size = UDim2.new(1, -140, 1, 0),
        Position = UDim2.new(0, 52, 0, 0),
        BackgroundTransparency = 1,
        Text = feature.Name,
        TextColor3 = Color3.fromRGB(245, 245, 245),
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 8,
    })

    -- Toggle switch
    local switchBg = Create("Frame", {
        Parent = row,
        Size = UDim2.new(0, 58, 0, 30),
        Position = UDim2.new(1, -72, 0.5, -15),
        BackgroundColor3 = Color3.fromRGB(70, 70, 80),
        BorderSizePixel = 0,
        ZIndex = 8,
    })
    Create("UICorner", {Parent = switchBg, CornerRadius = UDim.new(1, 0)})

    local knob = Create("Frame", {
        Parent = switchBg,
        Size = UDim2.new(0, 24, 0, 24),
        Position = UDim2.new(0, 3, 0.5, -12),
        BackgroundColor3 = Color3.fromRGB(240, 240, 240),
        BorderSizePixel = 0,
        ZIndex = 9,
    })
    Create("UICorner", {Parent = knob, CornerRadius = UDim.new(1, 0)})

    local btn = Create("TextButton", {
        Parent = row,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 10,
    })

    local toggled = false
    State.Toggles[feature.Key] = false

    btn.MouseButton1Click:Connect(function()
        PlayClick()
        toggled = not toggled
        State.Toggles[feature.Key] = toggled
        if toggled then
            Tween(switchBg, 0.2, {BackgroundColor3 = RGBColor(0, 0.5)})
            Tween(knob, 0.2, {Position = UDim2.new(1, -27, 0.5, -12)})
        else
            Tween(switchBg, 0.2, {BackgroundColor3 = Color3.fromRGB(70, 70, 80)})
            Tween(knob, 0.2, {Position = UDim2.new(0, 3, 0.5, -12)})
        end
    end)
end

for _, tab in ipairs(TabsData) do
    local page = Create("Frame", {
        Parent = ContentScroll,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 6,
    })
    Create("UIListLayout", {
        Parent = page,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })

    for _, feature in ipairs(Features[tab.Name]) do
        MakeToggleRow(page, feature)
    end

    PageFrames[tab.Name] = page
end

ShowTab("Combat")

-- ==================== OPEN / CLOSE / MINIMIZE ====================
local function OpenMenu()
    State.MenuOpen = true
    State.Minimized = false
    MainMenu.Visible = true
    MainMenu.Size = UDim2.new(0, 0, 0, 0)
    MainMenu.Position = State.Position
    Tween(MainMenu, 0.35, {Size = UDim2.new(0, 600, 0, 480)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local function CloseMenu()
    State.MenuOpen = false
    Tween(MainMenu, 0.25, {Size = UDim2.new(0, 0, 0, 0)})
    task.delay(0.3, function()
        if not State.MenuOpen then
            MainMenu.Visible = false
        end
    end)
end

local function ToggleMenu()
    if State.MenuOpen then
        CloseMenu()
    else
        OpenMenu()
    end
end

FloatBtn.MouseButton1Click:Connect(function()
    PlayClick()
    ToggleMenu()
end)

CloseBtn.MouseButton1Click:Connect(function()
    PlayClick()
    CloseMenu()
end)

MinBtn.MouseButton1Click:Connect(function()
    PlayClick()
    State.Minimized = not State.Minimized
    if State.Minimized then
        MainMenu.Visible = false
    else
        MainMenu.Visible = true
    end
end)

-- ==================== DRAGGING ====================
local function MakeDraggable(gui)
    local dragging, dragStart, startPos
    gui.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = gui.Position
            local conn
            conn = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    State.Position = gui.Position
                    conn:Disconnect()
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            gui.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            State.Position = gui.Position
        end
    end)
end

MakeDraggable(Header)

-- Floating button drag
local function MakeButtonDraggable(btn)
    local dragging, dragStart, startPos
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = btn.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end
MakeButtonDraggable(FloatBtn)

-- ==================== RGB ANIMATION LOOP ====================
RunService.RenderStepped:Connect(function()
    local grad = HSVToUDim2Gradient(0)
    if MainGrad then MainGrad.Color = grad end
    if FloatGrad then FloatGrad.Color = grad end
    if Grad then Grad.Color = grad end
    local c = RGBColor(0, 1)
    if MainStroke then MainStroke.Color = c end
    if FloatStroke then FloatStroke.Color = c end
    if GlowImg then GlowImg.ImageColor3 = c end
    if SplashGlow and SplashGlow.Parent then SplashGlow.ImageColor3 = c end
    if FloatLabel then FloatLabel.TextColor3 = Color3.fromRGB(255,255,255) end
    
    -- Update toggle switches (RGB when active)
    for key, on in pairs(State.Toggles) do
        if on then
            -- optional per-frame color refresh
        end
    end
end)

print("[TSB PREMIUM] Loaded! Key: Zrompik")
