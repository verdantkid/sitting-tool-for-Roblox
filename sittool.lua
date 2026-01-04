local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local tool = Instance.new("Tool")
tool.Name = "sit"
tool.RequiresHandle = false
tool.Parent = player.Backpack

function toolActivated()
	humanoid.Sit = true



end

tool.Activated:Connect(toolActivated)
tool.Unequipped:Connect(function()
	humanoid.Sit = false
end)