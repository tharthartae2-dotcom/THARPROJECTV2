--=====================================================================
--  THAR PROJECT V2 | NEON EDITION v3.3
--  Universal | Android + PC | Neon Glow + Minecraft Font
--  Password: THARV2
--=====================================================================

for _, name in ipairs({"Rayfield","TharProjectV2","TharPasswordGui"}) do
    local obj = game.CoreGui:FindFirstChild(name)
    if obj then pcall(function() obj:Destroy() end) end
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local LP = Players.LocalPlayer

local CORRECT_PASSWORD = "THARV2"

--=====================================================================
--  LOAD MINECRAFT FONT
--=====================================================================
pcall(function()
    local f = Instance.new("Font")
    f.Name = "MinecraftFont"
    f.Weight = Enum.FontWeight.Regular
    f.Family = "rbxasset://fonts/families/Michroma.json"
end)

--=====================================================================
--  PASSWORD GATE — NEON EDITION
--=====================================================================
local pg = Instance.new("ScreenGui")
pg.Name = "TharPasswordGui"
pg.IgnoreGuiInset = true
pg.ResetOnSpawn = false
pg.DisplayOrder = 999999
pg.Parent = game.CoreGui

-- Backdrop
local backdrop = Instance.new("Frame", pg)
backdrop.Size = UDim2.new(1,0,1,0)
backdrop.BackgroundColor3 = Color3.fromRGB(4, 6, 12)
backdrop.BackgroundTransparency = 0.05
backdrop.BorderSizePixel = 0

-- ===================== NEON GLOW BACKGROUND EFFECTS =====================
-- Animated grid / scanline
local scan = Instance.new("Frame", backdrop)
scan.Size = UDim2.new(1,0,0,3)
scan.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
scan.BackgroundTransparency = 0.3
scan.BorderSizePixel = 0
scan.ZIndex = 1
task.spawn(function()
    while scan.Parent do
        scan.Position = UDim2.new(0, 0, 0, -3)
        TS:Create(scan, TweenInfo.new(1.5, Enum.EasingStyle.Linear),
            {Position = UDim2.new(0, 0, 1, 0), BackgroundTransparency = 1}):Play()
        task.wait(1.5)
    end
end)

-- ===================== MAIN CARD =====================
local card = Instance.new("Frame", pg)
card.Size = UDim2.new(0, 400, 0, 290)
card.Position = UDim2.new(0.5, 0, 0.5, 0)
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.BackgroundColor3 = Color3.fromRGB(10, 14, 22)
card.BorderSizePixel = 0
card.ZIndex = 5
local cardCorner = Instance.new("UICorner", card)
cardCorner.CornerRadius = UDim.new(0, 16)

-- Drop shadow
local shadow = Instance.new("ImageLabel", card)
shadow.Size = UDim2.new(1, 60, 1, 60)
shadow.Position = UDim2.new(0.5, 0, 0.5, 8)
shadow.AnchorPoint = Vector2.new(0.5, 0.5)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://1316045217"
shadow.ImageColor3 = Color3.fromRGB(0, 100, 200)
shadow.ImageTransparency = 0.4
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10,10,118,118)
shadow.ZIndex = 4

-- ===================== NEON GLOW (di ujung/edges) =====================
-- Outer neon pulse border
local neon1 = Instance.new("Frame", card)
neon1.Size = UDim2.new(1, 8, 1, 8)
neon1.Position = UDim2.new(0.5, 0, 0.5, 0)
neon1.AnchorPoint = Vector2.new(0.5, 0.5)
neon1.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
neon1.BackgroundTransparency = 1
neon1.BorderSizePixel = 0
neon1.ZIndex = 3
local neon1Corner = Instance.new("UICorner", neon1)
neon1Corner.CornerRadius = UDim.new(0, 20)
local neon1Stroke = Instance.new("UIStroke", neon1)
neon1Stroke.Color = Color3.fromRGB(0, 170, 255)
neon1Stroke.Thickness = 2
neon1Stroke.Transparency = 0.3

-- Inner neon glow (blur effect pakai multiple strokes)
local neon2 = Instance.new("Frame", card)
neon2.Size = UDim2.new(1, 0, 1, 0)
neon2.Position = UDim2.new(0.5, 0, 0.5, 0)
neon2.AnchorPoint = Vector2.new(0.5, 0.5)
neon2.BackgroundTransparency = 1
neon2.BorderSizePixel = 0
neon2.ZIndex = 2
local neon2Corner = Instance.new("UICorner", neon2)
neon2Corner.CornerRadius = UDim.new(0, 16)
local neon2Stroke = Instance.new("UIStroke", neon2)
neon2Stroke.Color = Color3.fromRGB(120, 220, 255)
neon2Stroke.Thickness = 3
neon2Stroke.Transparency = 0.5

-- Corner accent lights (bintik neon di 4 ujung)
local function makeCornerGlow(posX, posY)
    local dot = Instance.new("Frame", card)
    dot.Size = UDim2.new(0, 10, 0, 10)
    dot.Position = UDim2.new(posX, 0, posY, 0)
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.BackgroundColor3 = Color3.fromRGB(150, 230, 255)
    dot.BorderSizePixel = 0
    dot.ZIndex = 6
    local c = Instance.new("UICorner", dot)
    c.CornerRadius = UDim.new(1, 0)
    local g = Instance.new("UIStroke", dot)
    g.Color = Color3.fromRGB(0, 170, 255)
    g.Thickness = 4
    g.Transparency = 0.2
    -- outer halo
    local halo = Instance.new("Frame", dot)
    halo.Size = UDim2.new(4, 0, 4, 0)
    halo.Position = UDim2.new(0.5, 0, 0.5, 0)
    halo.AnchorPoint = Vector2.new(0.5, 0.5)
    halo.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    halo.BackgroundTransparency = 0.7
    halo.BorderSizePixel = 0
    halo.ZIndex = 5
    local hc = Instance.new("UICorner", halo)
    hc.CornerRadius = UDim.new(1, 0)
    -- pulse
    task.spawn(function()
        while dot.Parent do
            TS:Create(halo, TweenInfo.new(0.9, Enum.EasingStyle.Sine), {BackgroundTransparency = 0.9}):Play()
            task.wait(0.9)
            TS:Create(halo, TweenInfo.new(0.9, Enum.EasingStyle.Sine), {BackgroundTransparency = 0.6}):Play()
            task.wait(0.9)
        end
    end)
    return dot
end
makeCornerGlow(0, 0)
makeCornerGlow(1, 0)
makeCornerGlow(0, 1)
makeCornerGlow(1, 1)

-- Pulse seluruh neon border
task.spawn(function()
    while neon1Stroke.Parent do
        TS:Create(neon1Stroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {Transparency = 0.7, Thickness = 3}):Play()
        TS:Create(neon2Stroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {Transparency = 0.8, Thickness = 2}):Play()
        task.wait(1.2)
        TS:Create(neon1Stroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {Transparency = 0.2, Thickness = 2}):Play()
        TS:Create(neon2Stroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {Transparency = 0.4, Thickness = 3}):Play()
        task.wait(1.2)
    end
end)

-- ===================== HEADER / TITLE (MINECRAFT FONT) =====================
local titleHolder = Instance.new("Frame", card)
titleHolder.Size = UDim2.new(1, -40, 0, 60)
titleHolder.Position = UDim2.new(0, 20, 0, 18)
titleHolder.BackgroundTransparency = 1
titleHolder.ZIndex = 7

-- Mine-ish drop shadow text
local titleShadow = Instance.new("TextLabel", titleHolder)
titleShadow.Size = UDim2.new(1,0,1,0)
titleShadow.Position = UDim2.new(0, 3, 0, 3)
titleShadow.BackgroundTransparency = 1
titleShadow.Text = "THAR PROJECT V2"
titleShadow.Font = Enum.Font.Fantasy
titleShadow.TextColor3 = Color3.fromRGB(0, 60, 130)
titleShadow.TextSize = 34
titleShadow.TextXAlignment = Enum.TextXAlignment.Center
titleShadow.ZIndex = 7

local title = Instance.new("TextLabel", titleHolder)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "THAR PROJECT V2"
title.Font = Enum.Font.Fantasy
title.TextColor3 = Color3.fromRGB(150, 230, 255)
title.TextSize = 34
title.TextXAlignment = Enum.TextXAlignment.Center
title.ZIndex = 8
local titleStroke = Instance.new("UIStroke", title)
titleStroke.Color = Color3.fromRGB(0, 170, 255)
titleStroke.Thickness = 2
titleStroke.Transparency = 0.1

-- Shine sweep across title
task.spawn(function()
    while title.Parent do
        title.TextColor3 = Color3.fromRGB(150, 230, 255)
        task.wait(0.15)
        title.TextColor3 = Color3.fromRGB(200, 245, 255)
        task.wait(0.15)
        title.TextColor3 = Color3.fromRGB(255, 255, 255)
        task.wait(0.15)
        title.TextColor3 = Color3.fromRGB(150, 230, 255)
        task.wait(2)
    end
end)

-- Subtitle
local sub = Instance.new("TextLabel", card)
sub.Size = UDim2.new(1, -40, 0, 20)
sub.Position = UDim2.new(0, 20, 0, 78)
sub.BackgroundTransparency = 1
sub.Text = "> enter password to unlock <"
sub.TextColor3 = Color3.fromRGB(120, 190, 230)
sub.Font = Enum.Font.Code
sub.TextSize = 14
sub.TextXAlignment = Enum.TextXAlignment.Center
sub.ZIndex = 7

-- small divider
local div = Instance.new("Frame", card)
div.Size = UDim2.new(0, 200, 0, 1)
div.Position = UDim2.new(0.5, 0, 0, 105)
div.AnchorPoint = Vector2.new(0.5, 0)
div.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
div.BorderSizePixel = 0
div.BackgroundTransparency = 0.3
div.ZIndex = 7

-- ===================== INPUT BOX =====================
local inputFrame = Instance.new("Frame", card)
inputFrame.Size = UDim2.new(1, -80, 0, 46)
inputFrame.Position = UDim2.new(0.5, 0, 0, 122)
inputFrame.AnchorPoint = Vector2.new(0.5, 0)
inputFrame.BackgroundColor3 = Color3.fromRGB(6, 12, 20)
inputFrame.BorderSizePixel = 0
inputFrame.ZIndex = 7
local inputCorner = Instance.new("UICorner", inputFrame)
inputCorner.CornerRadius = UDim.new(0, 10)
local inputStroke = Instance.new("UIStroke", inputFrame)
inputStroke.Color = Color3.fromRGB(0, 140, 220)
inputStroke.Thickness = 1.5
inputStroke.Transparency = 0

local box = Instance.new("TextBox", inputFrame)
box.Size = UDim2.new(1, -20, 1, 0)
box.Position = UDim2.new(0, 12, 0, 0)
box.BackgroundTransparency = 1
box.PlaceholderText = "••••••••"
box.PlaceholderColor3 = Color3.fromRGB(70, 100, 130)
box.Text = ""
box.TextColor3 = Color3.fromRGB(200, 240, 255)
box.Font = Enum.Font.Code
box.TextSize = 18
box.TextXAlignment = Enum.TextXAlignment.Center
box.ClearTextOnFocus = false
box.ZIndex = 8

-- ===================== ERROR LABEL =====================
local errLabel = Instance.new("TextLabel", card)
errLabel.Size = UDim2.new(1, -40, 0, 20)
errLabel.Position = UDim2.new(0, 20, 0, 176)
errLabel.BackgroundTransparency = 1
errLabel.Text = ""
errLabel.TextColor3 = Color3.fromRGB(255, 90, 120)
errLabel.Font = Enum.Font.Code
errLabel.TextSize = 13
errLabel.TextXAlignment = Enum.TextXAlignment.Center
errLabel.ZIndex = 7

-- ===================== BUTTON =====================
local btn = Instance.new("TextButton", card)
btn.Size = UDim2.new(1, -80, 0, 46)
btn.Position = UDim2.new(0.5, 0, 0, 205)
btn.AnchorPoint = Vector2.new(0.5, 0)
btn.BackgroundColor3 = Color3.fromRGB(0, 130, 210)
btn.BorderSizePixel = 0
btn.Text = "▶ UNLOCK ◀"
btn.TextColor3 = Color3.fromRGB(240, 250, 255)
btn.Font = Enum.Font.Fantasy
btn.TextSize = 18
btn.AutoButtonColor = false
btn.ZIndex = 7
local btnCorner = Instance.new("UICorner", btn)
btnCorner.CornerRadius = UDim.new(0, 10)
local btnStroke = Instance.new("UIStroke", btn)
btnStroke.Color = Color3.fromRGB(120, 220, 255)
btnStroke.Thickness = 1.5

btn.MouseEnter:Connect(function()
    TS:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 170, 255)}):Play()
    TS:Create(btnStroke, TweenInfo.new(0.15), {Thickness = 3}):Play()
end)
btn.MouseLeave:Connect(function()
    TS:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 130, 210)}):Play()
    TS:Create(btnStroke, TweenInfo.new(0.15), {Thickness = 1.5}):Play()
end)

-- Button idle glow pulse
task.spawn(function()
    while btn.Parent do
        TS:Create(btnStroke, TweenInfo.new(1, Enum.EasingStyle.Sine), {Transparency = 0.6}):Play()
        task.wait(1)
        TS:Create(btnStroke, TweenInfo.new(1, Enum.EasingStyle.Sine), {Transparency = 0}):Play()
        task.wait(1)
    end
end)

-- ===================== FOOTER =====================
local foot = Instance.new("TextLabel", card)
foot.Size = UDim2.new(1, -40, 0, 16)
foot.Position = UDim2.new(0, 20, 1, -22)
foot.BackgroundTransparency = 1
foot.Text = "v3.3 • neon edition • thar projects"
foot.TextColor3 = Color3.fromRGB(70, 110, 140)
foot.Font = Enum.Font.Code
foot.TextSize = 11
foot.TextXAlignment = Enum.TextXAlignment.Center
foot.ZIndex = 7

-- Card entry animation
card.Position = UDim2.new(0.5, 0, 0.5, 40)
card.BackgroundTransparency = 1
TS:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    {Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 0}):Play()

--=====================================================================
--  MAIN SCRIPT (dipanggil setelah password benar)
--=====================================================================
local function loadMainScript()

    if pg and pg.Parent then pg:Destroy() end

    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

    local Lighting = game:GetService("Lighting")
    local Workspace = game:GetService("Workspace")
    local Camera = Workspace.CurrentCamera

    local Window = Rayfield:CreateWindow({
        Name = "THAR PROJECT V2 🚀",
        LoadingTitle = "THAR PROJECT V2",
        LoadingSubtitle = "NEON EDITION v3.3",
        ConfigurationSaving = { Enabled = false },
        KeySystem = false,
        Theme = {
            TextColor = Color3.fromRGB(225, 240, 255),
            Background = Color3.fromRGB(8, 12, 20),
            Topbar = Color3.fromRGB(12, 20, 30),
            Shadow = Color3.fromRGB(4, 6, 12),
            NotificationBackground = Color3.fromRGB(14, 24, 36),
            NotificationActionsBackground = Color3.fromRGB(0, 130, 200),
            TabBackground = Color3.fromRGB(18, 30, 44),
            TabStroke = Color3.fromRGB(0, 100, 160),
            TabBackgroundSelected = Color3.fromRGB(0, 130, 200),
            TabTextColor = Color3.fromRGB(150, 180, 210),
            SelectedTabTextColor = Color3.fromRGB(240, 250, 255),
            ElementBackground = Color3.fromRGB(14, 24, 36),
            ElementBackgroundHover = Color3.fromRGB(22, 36, 52),
            SecondaryElementBackground = Color3.fromRGB(10, 18, 28),
            ElementStroke = Color3.fromRGB(0, 90, 140),
            SecondaryElementStroke = Color3.fromRGB(0, 70, 110),
            SliderBackground = Color3.fromRGB(0, 90, 140),
            SliderProgress = Color3.fromRGB(0, 170, 255),
            SliderStroke = Color3.fromRGB(120, 220, 255),
            ToggleBackground = Color3.fromRGB(20, 32, 46),
            ToggleEnabled = Color3.fromRGB(0, 150, 230),
            ToggleDisabled = Color3.fromRGB(60, 75, 90),
            ToggleEnabledStroke = Color3.fromRGB(120, 220, 255),
            ToggleDisabledStroke = Color3.fromRGB(90, 105, 120),
            ToggleEnabledOuterStroke = Color3.fromRGB(0, 100, 160),
            ToggleDisabledOuterStroke = Color3.fromRGB(40, 50, 65),
            DropdownSelected = Color3.fromRGB(0, 100, 150),
            DropdownUnselected = Color3.fromRGB(14, 24, 36),
            InputBackground = Color3.fromRGB(10, 18, 28),
            InputStroke = Color3.fromRGB(0, 100, 150),
            PlaceholderColor = Color3.fromRGB(110, 140, 170)
        }
    })

    --=====================================================================
    -- STATE & HELPERS
    --=====================================================================
    local State = {
        Fly=false, FlySpeed=50,
        NoClip=false, InfJump=false,
        WalkSpeed=16, JumpPower=50
    }

    local function getHum() return LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") end
    local function getHRP() return LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") end

    --=====================================================================
    -- FLY
    --=====================================================================
    local flyBV, flyBG, flyConn
    local flyActive = false

    local function startFly()
        local hrp = getHRP(); if not hrp then return end
        if flyActive then return end
        flyActive = true

        flyBV = Instance.new("BodyVelocity")
        flyBV.Name = "THAR_FlyBV"
        flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        flyBV.Velocity = Vector3.zero
        flyBV.P = 1250
        flyBV.Parent = hrp

        flyBG = Instance.new("BodyGyro")
        flyBG.Name = "THAR_FlyBG"
        flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        flyBG.P = 3000
        flyBG.D = 500
        flyBG.CFrame = hrp.CFrame
        flyBG.Parent = hrp

        if flyConn then flyConn:Disconnect() end
        flyConn = RunService.RenderStepped:Connect(function()
            if not State.Fly then return end
            local hrp2 = getHRP()
            if not hrp2 then flyActive = false; return end
            if not flyBV or not flyBV.Parent then
                flyBV = Instance.new("BodyVelocity")
                flyBV.Name="THAR_FlyBV"; flyBV.MaxForce=Vector3.new(9e9,9e9,9e9)
                flyBV.Velocity=Vector3.zero; flyBV.P=1250; flyBV.Parent=hrp2
            end
            if not flyBG or not flyBG.Parent then
                flyBG = Instance.new("BodyGyro")
                flyBG.Name="THAR_FlyBG"; flyBG.MaxTorque=Vector3.new(9e9,9e9,9e9)
                flyBG.P=3000; flyBG.D=500; flyBG.CFrame=hrp2.CFrame; flyBG.Parent=hrp2
            end

            local cam = Camera.CFrame
            local dir = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end

            if dir.Magnitude > 0 then
                dir = dir.Unit * State.FlySpeed
            end
            flyBV.Velocity = dir
            flyBG.CFrame = cam
        end)
    end

    local function stopFly()
        State.Fly = false
        flyActive = false
        if flyConn then flyConn:Disconnect(); flyConn = nil end
        local hrp = getHRP()
        if hrp then
            local bv = hrp:FindFirstChild("THAR_FlyBV"); if bv then bv:Destroy() end
            local bg = hrp:FindFirstChild("THAR_FlyBG"); if bg then bg:Destroy() end
        end
        flyBV, flyBG = nil, nil
    end

    --=====================================================================
    -- NOCLIP
    --=====================================================================
    local noclipConn
    local function startNoClip()
        if noclipConn then noclipConn:Disconnect() end
        noclipConn = RunService.Stepped:Connect(function()
            if not State.NoClip then return end
            local char = LP.Character; if not char then return end
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
            end
        end)
    end

    --=====================================================================
    -- INF JUMP
    --=====================================================================
    local infJumpConn
    local function startInfJump()
        if infJumpConn then infJumpConn:Disconnect() end
        infJumpConn = UIS.JumpRequest:Connect(function()
            if not State.InfJump then return end
            local h = getHum()
            if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
        end)
    end

    --=====================================================================
    -- TAB MAIN
    --=====================================================================
    local MainTab = Window:CreateTab("Main 🏠", 4483362458)

    local function refreshPlayers()
        local names = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then table.insert(names, p.Name) end
        end
        if #names == 0 then names = {"(kosong)"} end
        return names
    end

    MainTab:CreateDropdown({
        Name = "Teleport ke Player",
        Options = refreshPlayers(),
        CurrentOption = {},
        MultipleOptions = false,
        Flag = "TPDrop",
        Callback = function(opt)
            local name = type(opt)=="table" and opt[1] or opt
            local t = Players:FindFirstChild(name)
            if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") and getHRP() then
                getHRP().CFrame = t.Character.HumanoidRootPart.CFrame + Vector3.new(0,2,0)
            end
        end
    })

    MainTab:CreateButton({
        Name = "Teleport ke Spawn",
        Callback = function()
            local sp = Workspace:FindFirstChildOfClass("SpawnLocation")
            if sp and getHRP() then
                getHRP().CFrame = sp.CFrame + Vector3.new(0,5,0)
            else
                Rayfield:Notify({Title="THAR", Content="Spawn tidak ditemukan!", Duration=3})
            end
        end
    })

    MainTab:CreateSlider({
        Name = "WalkSpeed", Range = {1, 500}, Increment = 1,
        Suffix = "ws", CurrentValue = 16, Flag = "WS",
        Callback = function(v)
            State.WalkSpeed = v
            local h = getHum(); if h then h.WalkSpeed = v end
        end
    })

    MainTab:CreateSlider({
        Name = "JumpPower", Range = {1, 500}, Increment = 1,
        Suffix = "jp", CurrentValue = 50, Flag = "JP",
        Callback = function(v)
            State.JumpPower = v
            local h = getHum(); if h then h.UseJumpPower = true; h.JumpPower = v end
        end
    })

    MainTab:CreateSlider({
        Name = "Fly Speed", Range = {10, 300}, Increment = 1,
        Suffix = "fs", CurrentValue = 50, Flag = "FS",
        Callback = function(v) State.FlySpeed = v end
    })

    MainTab:CreateToggle({
        Name = "Fly (Infinite Yield Style)",
        CurrentValue = false, Flag = "Fly",
        Callback = function(v)
            State.Fly = v
            if v then startFly() else stopFly() end
        end
    })

    MainTab:CreateToggle({
        Name = "NoClip (Tembus Dinding)",
        CurrentValue = false, Flag = "NoClip",
        Callback = function(v)
            State.NoClip = v
            if v then
                startNoClip()
                Rayfield:Notify({Title="THAR", Content="NoClip ON 🚪", Duration=2})
            else
                if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
                local char = LP.Character
                if char then
                    for _, p in ipairs(char:GetDescendants()) do
                        if p:IsA("BasePart") then p.CanCollide = true end
                    end
                end
            end
        end
    })

    MainTab:CreateToggle({
        Name = "Infinite Jump ♾️",
        CurrentValue = false, Flag = "InfJump",
        Callback = function(v)
            State.InfJump = v
            if v then
                startInfJump()
                Rayfield:Notify({Title="THAR", Content="Infinite Jump ON ♾️", Duration=2})
            else
                if infJumpConn then infJumpConn:Disconnect(); infJumpConn = nil end
            end
        end
    })

    --=====================================================================
    -- TAB VISUAL
    --=====================================================================
    local VisTab = Window:CreateTab("Visual 👁️", 4483362458)

    VisTab:CreateToggle({
        Name = "Hide Nickname (semua player)",
        CurrentValue = false, Flag = "HideNick",
        Callback = function(v)
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character and p.Character:FindFirstChild("Head") then
                    local head = p.Character.Head
                    local old = head:FindFirstChild("TharHideName")
                    if v and not old then
                        local bg = Instance.new("BillboardGui", head)
                        bg.Name = "TharHideName"; bg.Size = UDim2.new(0,0,0,0)
                    elseif not v and old then old:Destroy() end
                end
            end
        end
    })

    VisTab:CreateToggle({
        Name = "Hide Karakter Sendiri",
        CurrentValue = false, Flag = "HideChar",
        Callback = function(v)
            local char = LP.Character; if not char then return end
            for _, part in ipairs(char:GetDescendants()) do
                pcall(function()
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.Transparency = v and 1 or 0
                    elseif part:IsA("Decal") or part:IsA("Texture") then
                        part.Transparency = v and 1 or 0
                    end
                end)
            end
        end
    })

    VisTab:CreateToggle({
        Name = "ESP Player (Highlight)",
        CurrentValue = false, Flag = "ESP",
        Callback = function(v)
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local old = p.Character:FindFirstChild("TharESP")
                    if v and not old then
                        local h = Instance.new("Highlight", p.Character)
                        h.Name = "TharESP"
                        h.FillColor = Color3.fromRGB(0, 170, 255)
                        h.OutlineColor = Color3.fromRGB(255,255,255)
                        h.FillTransparency = 0.5
                    elseif not v and old then old:Destroy() end
                end
            end
        end
    })

    VisTab:CreateButton({
        Name = "Boost FPS 🚀",
        Callback = function()
            pcall(function()
                for _, v in ipairs(Lighting:GetChildren()) do
                    if v:IsA("PostEffect") then v.Enabled = false end
                end
                Lighting.GlobalShadows = false
                Lighting.FogEnd = 1e6
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                for _, v in ipairs(Workspace:GetDescendants()) do
                    if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
                        v.Enabled = false
                    end
                end
            end)
            Rayfield:Notify({Title="THAR", Content="FPS Boosted ✅", Duration=3})
        end
    })

    VisTab:CreateToggle({
        Name = "Anti Lag", CurrentValue = false, Flag = "AntiLag",
        Callback = function(v)
            if v then
                pcall(function()
                    for _, v2 in ipairs(Workspace:GetDescendants()) do
                        if v2:IsA("BasePart") then
                            v2.Material = Enum.Material.SmoothPlastic
                            v2.CastShadow = false
                        end
                    end
                end)
                Rayfield:Notify({Title="THAR", Content="Anti Lag ON", Duration=2})
            end
        end
    })

    --=====================================================================
    -- TAB ALL SCRIPTS
    --=====================================================================
    local ScriptsTab = Window:CreateTab("All Scripts 📦", 4483362458)

    local ScriptList = {
        {"Infinite Yield ♾️", "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source", "Admin Commands"},
        {"Dark Dex 🔍", "https://raw.githubusercontent.com/Pepper-Boy/Dark-Dex/main/DarkDex", "Explorer & Editor"},
        {"Hydroxide ⚗️", "https://raw.githubusercontent.com/Upbolt/Hydroxide/revision/module/init.lua", "Lua runtime"},
        {"Orion 🌌", "https://raw.githubusercontent.com/shlexware/Orion/main/source", "UI Library"},
        {"Nameless Admin 🎩", "https://raw.githubusercontent.com/PrismGX/NamelessAdminV2/main/Loader.lua", "Admin panel"},
        {"Reviz Admin ⚙️", "https://raw.githubusercontent.com/NoSkillPureluck/Reviz/main/Reviz", "Admin alternate"},
        {"Kavo UI 🎨", "https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua", "UI Library"},
        {"Fluent UI 💠", "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Init.lua", "UI Framework"},
        {"Universal ESP 👁️", "https://raw.githubusercontent.com/lostprophett/UniversalESP/main/ESP.lua", "Player ESP"},
        {"Aimbot Universal 🎯", "https://raw.githubusercontent.com/Exunys/Aimbot-V3/main/Main.lua", "Universal Aimbot"},
        {"Auto Clicker 🖱️", "https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Games/AutoClicker.lua", "Auto click"}
    }

    for _, s in ipairs(ScriptList) do
        ScriptsTab:CreateButton({
            Name = s[1] .. " — " .. s[3],
            Callback = function()
                Rayfield:Notify({Title="THAR", Content="Loading "..s[1].."...", Duration=2})
                task.spawn(function()
                    local ok, err = pcall(function()
                        loadstring(game:HttpGet(s[2]))()
                    end)
                    if not ok then
                        Rayfield:Notify({Title="Gagal", Content=tostring(err):sub(1, 80), Duration=4})
                    end
                end)
            end
        })
    end

    --=====================================================================
    -- TAB EXTRA
    --=====================================================================
    local ExtraTab = Window:CreateTab("Extra ⚙️", 4483362458)

    ExtraTab:CreateButton({
        Name = "Rejoin Server 🔁",
        Callback = function()
            local TPS = game:GetService("TeleportService")
            if game.JobId ~= "" then
                TPS:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP)
            else
                TPS:Teleport(game.PlaceId, LP)
            end
        end
    })

    ExtraTab:CreateButton({
        Name = "Lihat Profil Saya",
        Callback = function()
            Rayfield:Notify({
                Title = "Profil",
                Content = string.format(
                    "Nama: %s\nUserID: %d\nUmur akun: %d hari\nMembership: %s",
                    LP.Name, LP.UserId, LP.AccountAge, LP.MembershipType.Name),
                Duration = 6
            })
        end
    })

    ExtraTab:CreateButton({
        Name = "Server Hop 🌐",
        Callback = function()
            task.spawn(function()
                Rayfield:Notify({Title="THAR", Content="Server hopping...", Duration=2})
                local HttpService = game:GetService("HttpService")
                local TPS = game:GetService("TeleportService")
                local ok, servers = pcall(function()
                    return HttpService:JSONDecode(game:HttpGet(
                        "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100"))
                end)
                if ok and servers and servers.data then
                    for _, srv in ipairs(servers.data) do
                        if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
                            TPS:TeleportToPlaceInstance(game.PlaceId, srv.id, LP)
                            return
                        end
                    end
                end
                Rayfield:Notify({Title="THAR", Content="Server tidak ditemukan", Duration=3})
            end)
        end
    })

    --=====================================================================
    -- TAB FUN
    --=====================================================================
    local FunTab = Window:CreateTab("Fun 😂", 4483362458)

    FunTab:CreateButton({
        Name = "Jumpscare 😱 (Horror 10 Menit)",
        Callback = function()
            local old = game.CoreGui:FindFirstChild("TharJumpscare")
            if old then old:Destroy() end

            local gui = Instance.new("ScreenGui")
            gui.Name = "TharJumpscare"
            gui.IgnoreGuiInset = true
            gui.ResetOnSpawn = false
            gui.DisplayOrder = 999999
            gui.Parent = game.CoreGui

            local frame = Instance.new("Frame", gui)
            frame.Size = UDim2.new(1,0,1,0)
            frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
            frame.BorderSizePixel = 0
            frame.ZIndex = 1

            local flash = Instance.new("Frame", frame)
            flash.Size = UDim2.new(1,0,1,0)
            flash.BackgroundColor3 = Color3.fromRGB(70, 0, 0)
            flash.BackgroundTransparency = 0.55
            flash.BorderSizePixel = 0
            flash.ZIndex = 2

            task.spawn(function()
                while flash.Parent do
                    TS:Create(flash, TweenInfo.new(0.35, Enum.EasingStyle.Sine), {BackgroundTransparency=0.85}):Play()
                    task.wait(0.35)
                    TS:Create(flash, TweenInfo.new(0.35, Enum.EasingStyle.Sine), {BackgroundTransparency=0.55}):Play()
                    task.wait(0.35)
                end
            end)

            local text = Instance.new("TextLabel", frame)
            text.Size = UDim2.new(1,0,1,0)
            text.BackgroundTransparency = 1
            text.Text = "you are idiot haha"
            text.TextColor3 = Color3.fromRGB(255,0,0)
            text.Font = Enum.Font.Fantasy
            text.TextScaled = true
            text.TextWrapped = true
            text.TextStrokeTransparency = 0
            text.TextStrokeColor3 = Color3.fromRGB(0,0,0)
            text.TextSize = 10
            text.ZIndex = 3

            TS:Create(text, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize=200}):Play()

            task.spawn(function()
                while text.Parent do
                    text.Rotation = math.random(-4,4)
                    task.wait(0.08)
                end
            end)

            local face = Instance.new("TextLabel", frame)
            face.Size = UDim2.new(0.4,0,0.4,0)
            face.Position = UDim2.new(0.3,0,0.05,0)
            face.BackgroundTransparency = 1
            face.Text = "👹"
            face.Font = Enum.Font.Fantasy
            face.TextScaled = true
            face.TextTransparency = 0.3
            face.ZIndex = 2

            local closeBtn = Instance.new("TextButton", frame)
            closeBtn.Size = UDim2.new(0,60,0,60)
            closeBtn.Position = UDim2.new(1,-80,0,20)
            closeBtn.BackgroundColor3 = Color3.fromRGB(120,0,0)
            closeBtn.BorderSizePixel = 0
            closeBtn.Text = "X"
            closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
            closeBtn.TextScaled = true
            closeBtn.Font = Enum.Font.Fantasy
            closeBtn.ZIndex = 10
            closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

            local s = Instance.new("Sound", gui)
            s.SoundId = "rbxassetid://9045479381"
            s.Volume = 3
            s.Looped = true
            pcall(function() s:Play() end)

            Rayfield:Notify({Title="Jumpscare 😱",
                Content="Horror mode 10 menit aktif! Klik X untuk berhenti.", Duration=5})

            task.delay(600, function()
                if gui and gui.Parent then gui:Destroy() end
            end)
        end
    })

    Rayfield:Notify({
        Title = "THAR PROJECT V2",
        Content = "NEON EDITION v3.3 Loaded! ⚡",
        Duration = 5
    })
end

--=====================================================================
--  PASSWORD VALIDATION
--=====================================================================
local function tryUnlock()
    local input = box.Text
    if input == CORRECT_PASSWORD then
        errLabel.Text = "✅ ACCESS GRANTED"
        errLabel.TextColor3 = Color3.fromRGB(80, 255, 140)
        inputStroke.Color = Color3.fromRGB(80, 255, 140)

        TS:Create(card, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In),
            {Position = UDim2.new(0.5, 0, 0.5, -80), BackgroundTransparency = 1}):Play()
        for _, v in ipairs(card:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
                pcall(function()
                    TS:Create(v, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
                end)
            end
        end
        TS:Create(neon1Stroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
        TS:Create(neon2Stroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
        TS:Create(btnStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
        task.wait(0.5)

        local ok, err = pcall(loadMainScript)
        if not ok then warn("[THAR] Error: " .. tostring(err)) end

        task.spawn(function()
            local fade = Instance.new("Frame", pg)
            fade.Size = UDim2.new(1,0,1,0)
            fade.BackgroundColor3 = Color3.fromRGB(4, 6, 12)
            fade.BackgroundTransparency = 1
            fade.BorderSizePixel = 0
            fade.ZIndex = 50
            TS:Create(fade, TweenInfo.new(0.5), {BackgroundTransparency = 0}):Play()
            task.wait(0.6)
            if pg and pg.Parent then pg:Destroy() end
        end)
    else
        errLabel.Text = "❌ WRONG PASSWORD!"
        errLabel.TextColor3 = Color3.fromRGB(255, 80, 120)
        inputStroke.Color = Color3.fromRGB(255, 80, 120)
        local origPos = card.Position
        for i = 1, 4 do
            TS:Create(card, TweenInfo.new(0.05),
                {Position = origPos + UDim2.new(0, (i%2==0) and 12 or -12, 0, 0)}):Play()
            task.wait(0.05)
        end
        TS:Create(card, TweenInfo.new(0.05), {Position = origPos}):Play()
        box.Text = ""
    end
end

btn.MouseButton1Click:Connect(tryUnlock)
box.FocusLost:Connect(function(enter) if enter then tryUnlock() end end)