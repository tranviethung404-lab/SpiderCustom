-- SpiderCustom
-- Purple Neon Spider Companion
-- Local visual companion

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

local old = workspace:FindFirstChild("SpiderCustom")
if old then old:Destroy() end

local spider = Instance.new("Model")
spider.Name = "SpiderCustom"
spider.Parent = workspace

local function makePart(name, size, color, shape)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Shape = shape or Enum.PartType.Block
    p.Color = color
    p.Material = Enum.Material.Neon
    p.Anchored = true
    p.CanCollide = false
    p.Parent = spider
    return p
end

local purple = Color3.fromRGB(170, 0, 255)
local black = Color3.fromRGB(25, 15, 40)

local body = makePart(
    "SpiderBody",
    Vector3.new(2, 1, 2),
    black,
    Enum.PartType.Ball
)

local head = makePart(
    "SpiderHead",
    Vector3.new(1.2, 1, 1.2),
    purple,
    Enum.PartType.Ball
)

local eyes = {}
for i = 1, 2 do
    eyes[i] = makePart(
        "NeonEye",
        Vector3.new(0.2, 0.2, 0.2),
        Color3.fromRGB(255, 0, 255),
        Enum.PartType.Ball
    )
end

local legs = {}

for i = 1, 8 do
    legs[i] = {
        upper = makePart("LegUpper", Vector3.new(0.18, 1, 0.18), purple),
        lower = makePart("LegLower", Vector3.new(0.15, 1, 0.15), black)
    }
end

local function placeBetween(part, a, b)
    local middle = (a + b) / 2
    part.Size = Vector3.new(
        part.Size.X,
        (a - b).Magnitude,
        part.Size.Z
    )
    part.CFrame = CFrame.lookAt(middle, b)
        * CFrame.Angles(math.pi / 2, 0, 0)
end

local connection
local start = tick()

connection = RunService.Heartbeat:Connect(function()
    if not root or not root.Parent then
        character = player.Character
        root = character and character:FindFirstChild("HumanoidRootPart")
        return
    end

    local t = tick() - start
    local base = root.CFrame * CFrame.new(0, 2, 4)

    body.CFrame = base
    head.CFrame = base * CFrame.new(0, 0.1, -1.1)

    eyes[1].CFrame = head.CFrame * CFrame.new(-0.3, 0.15, -0.5)
    eyes[2].CFrame = head.CFrame * CFrame.new(0.3, 0.15, -0.5)

    for i = 1, 8 do
        local side = i <= 4 and -1 or 1
        local index = (i - 1) % 4
        local phase = t * 7 + index * math.pi / 2

        local x = side * (0.7 + index * 0.12)
        local z = (index - 1.5) * 0.55

        local hip = (base * CFrame.new(x, 0, z)).Position

        local foot = (
            base * CFrame.new(
                side * 1.5,
                -0.5 + math.sin(phase) * 0.3,
                z + math.cos(phase) * 0.4
            )
        ).Position

        local knee = (hip + foot) / 2
            + Vector3.new(side * 0.5, 0.3, 0)

        placeBetween(legs[i].upper, hip, knee)
        placeBetween(legs[i].lower, knee, foot)
    end
end)

print("SpiderCustom loaded!")-- SpiderCustom
-- Purple Neon Spider Companion
-- Local visual companion

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

local old = workspace:FindFirstChild("SpiderCustom")
if old then old:Destroy() end

local spider = Instance.new("Model")
spider.Name = "SpiderCustom"
spider.Parent = workspace

local function makePart(name, size, color, shape)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Shape = shape or Enum.PartType.Block
    p.Color = color
    p.Material = Enum.Material.Neon
    p.Anchored = true
    p.CanCollide = false
    p.Parent = spider
    return p
end

local purple = Color3.fromRGB(170, 0, 255)
local black = Color3.fromRGB(25, 15, 40)

local body = makePart(
    "SpiderBody",
    Vector3.new(2, 1, 2),
    black,
    Enum.PartType.Ball
)

local head = makePart(
    "SpiderHead",
    Vector3.new(1.2, 1, 1.2),
    purple,
    Enum.PartType.Ball
)

local eyes = {}
for i = 1, 2 do
    eyes[i] = makePart(
        "NeonEye",
        Vector3.new(0.2, 0.2, 0.2),
        Color3.fromRGB(255, 0, 255),
        Enum.PartType.Ball
    )
end

local legs = {}

for i = 1, 8 do
    legs[i] = {
        upper = makePart("LegUpper", Vector3.new(0.18, 1, 0.18), purple),
        lower = makePart("LegLower", Vector3.new(0.15, 1, 0.15), black)
    }
end

local function placeBetween(part, a, b)
    local middle = (a + b) / 2
    part.Size = Vector3.new(
        part.Size.X,
        (a - b).Magnitude,
        part.Size.Z
    )
    part.CFrame = CFrame.lookAt(middle, b)
        * CFrame.Angles(math.pi / 2, 0, 0)
end

local connection
local start = tick()

connection = RunService.Heartbeat:Connect(function()
    if not root or not root.Parent then
        character = player.Character
        root = character and character:FindFirstChild("HumanoidRootPart")
        return
    end

    local t = tick() - start
    local base = root.CFrame * CFrame.new(0, 2, 4)

    body.CFrame = base
    head.CFrame = base * CFrame.new(0, 0.1, -1.1)

    eyes[1].CFrame = head.CFrame * CFrame.new(-0.3, 0.15, -0.5)
    eyes[2].CFrame = head.CFrame * CFrame.new(0.3, 0.15, -0.5)

    for i = 1, 8 do
        local side = i <= 4 and -1 or 1
        local index = (i - 1) % 4
        local phase = t * 7 + index * math.pi / 2

        local x = side * (0.7 + index * 0.12)
        local z = (index - 1.5) * 0.55

        local hip = (base * CFrame.new(x, 0, z)).Position

        local foot = (
            base * CFrame.new(
                side * 1.5,
                -0.5 + math.sin(phase) * 0.3,
                z + gmath.cos(phase) * 0.4
            )
        ).Position

        local knee = (hip + foot) / 2
            + Vector3.new(side * 0.5, 0.3, 0)

        placeBetween(legs[i].upper, hip, knee)
        placeBetween(legs[i].lower, knee, foot)
    end
end)

print("SpiderCustom loaded!")
