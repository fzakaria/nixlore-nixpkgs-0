From: "sam-tee" <93236986+sam-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprgrass: 0.8.2-unstable-2025-10-08 -> 0.54.2
Date: Sun, 22 Mar 2026 22:34:19 +0000
Message-ID: <502329.patch.a0b48a895466@nixpkgs.nixlore.dev>
In-Reply-To: <502329@nixpkgs.nixlore.dev>
References: <502329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502329/commits/a0b48a89546676262239ad66ebe3f198e58950a7
X-GitHub-Login: sam-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprland-plugins/hyprgrass.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
index 7d0fbc2f1e16..ce607af9b156 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
@@ -12,13 +12,13 @@
 
 mkHyprlandPlugin {
   pluginName = "hyprgrass";
-  version = "0.8.2-unstable-2025-10-08";
+  version = "0.54.2";
 
   src = fetchFromGitHub {
     owner = "horriblename";
     repo = "hyprgrass";
-    rev = "fdfa60d464a18ae20b7a7bc63c0d2336f37c164b";
-    hash = "sha256-2Y2D2wuNqSldprawq8BSca90gSYSR5ZKL5ZW2YAV2F8=";
+    rev = "hl-0.54.2";
+    hash = "sha256-XI9j4gXRMeMR+dycRMZ1QwbVK5xYoXDBbihFeGapv04=";
   };
 
   nativeBuildInputs = [
