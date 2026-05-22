local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local function optimizeGame()
    Lighting.GlobalShadows = false
    Lighting.Brightness = 2
    Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150)
    Lighting.FogEnd = 100000
    
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Decal") or obj:IsA("Texture") or 
           obj:IsA("Sparkles") or obj:IsA("Fire") or 
           obj:IsA("Smoke") or obj:IsA("PostEffect") then
            obj:Destroy()
        elseif obj:IsA("Part") or obj:IsA("MeshPart") or obj:IsA("UnionOperation") then
            obj.Material = Enum.Material.Plastic
            obj.Reflectance = 0
        end
    end
    
    for _, effect in pairs(Lighting:GetChildren()) do
        if effect:IsA("Atmosphere") or effect:IsA("BloomEffect") or 
           effect:IsA("SunRaysEffect") or effect:IsA("BlurEffect") then
            effect:Destroy()
        end
    end
    
    print("Optimization: Done, bro! 🧊")
end

optimizeGame()

Workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("Sparkles") then
        obj:Destroy()
    end
end)
