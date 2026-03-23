local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- ウィンドウの作成
local Window = Rayfield:CreateWindow({
   Name = "brainrot Evolution | Teleports",
   LoadingTitle = "Loading Interface...",
   LoadingSubtitle = "by senasena814",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "GardenEndSettings",
      FileName = "TeleportConfig"
   },
   KeySystem = false, 
})

-- タブの作成
local Tab = Window:CreateTab("Teleports", 4483362458) -- アイコンID

-- テレポート関数の定義
local function tp(pos)
    local player = game.Players.LocalPlayer
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")
    root.CFrame = CFrame.new(pos + Vector3.new(0, 5, 0))
end

-- セクションの追加（見出し）
Tab:CreateSection("Main Locations")

-- ボタン一括作成
local locations = {
    {"Patapim TP", Vector3.new(-473, 199, 654)},
    {"Brainlot City TP", Vector3.new(629, 158, 1868)},
    {"Larila Desert TP", Vector3.new(573, 110, -17)},
    {"Ocean TP", Vector3.new(-218, 112, -1846)},
    {"Anbarab TP", Vector3.new(-1558, 150, 1577)},
    {"Sicretera TP", Vector3.new(-2589, 117, -878)},
    {"Rero TP", Vector3.new(-2225, 294, -3630)},
    {"Udin TP", Vector3.new(1345, -39, -4223)},
    {"Nitmea TP", Vector3.new(-3869, 55, 948)},
    {"Kepat TP", Vector3.new(-1755, 202, 5049)},
    {"Grep TP", Vector3.new(-3600, 201, 2210)},
    {"Goaat TP", Vector3.new(-6881, 78, -2227)},
    {"Sutoroberry TP", Vector3.new(-7112, 37, 2695)},
    {"Katabura TP", Vector3.new(-2486, 498, -6043)},
    {"Toire TP", Vector3.new(-6581, 653, -6809)},
    {"Bevn TP", Vector3.new(-10890, 781, -14736)}
}

for _, data in pairs(locations) do
    Tab:CreateButton({
        Name = data[1],
        Callback = function()
            tp(data[2])
        end,
    })
end

-- 起動通知
Rayfield:Notify({
   Title = "Success",
   Content = "Teleport Script Loaded!",
   Duration = 3,
   Image = 4483362458,
})
