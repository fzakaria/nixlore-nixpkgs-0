From: "Sam Tee" <93236986+sam-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
Date: Sun, 22 Mar 2026 22:34:20 +0000
Message-ID: <502329.patch.882dc7ce6757@nixpkgs.nixlore.dev>
In-Reply-To: <502329@nixpkgs.nixlore.dev>
References: <502329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502329/commits/882dc7ce6757017d54df455de2c8bd2d8513c7ac
X-GitHub-Login: sam-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 .../window-managers/hyprwm/hyprland-plugins/hyprgrass.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
index ce607af9b156..8805e1120306 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
@@ -17,7 +17,7 @@ mkHyprlandPlugin {
   src = fetchFromGitHub {
     owner = "horriblename";
     repo = "hyprgrass";
-    rev = "hl-0.54.2";
+    tag = "hl-0.54.2";
     hash = "sha256-XI9j4gXRMeMR+dycRMZ1QwbVK5xYoXDBbihFeGapv04=";
   };
 
