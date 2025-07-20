From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hyprlandPlugins.hyprspace: 0-unstable-2025-05-09 -> 0-unstable-2025-07-16
Date: Sun, 20 Jul 2025 11:32:32 +0000
Message-ID: <426893.patch.1488dfdef798@nixpkgs.nixlore.dev>
In-Reply-To: <426893@nixpkgs.nixlore.dev>
References: <426893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426893/commits/1488dfdef798a8687198e4e6ff6ac6f9b31588ee
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprland-plugins/hyprspace.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
index 51aa0db52b88..a8bd1bcae619 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
@@ -8,13 +8,13 @@
 
 mkHyprlandPlugin hyprland {
   pluginName = "hyprspace";
-  version = "0-unstable-2025-05-09";
+  version = "0-unstable-2025-07-16";
 
   src = fetchFromGitHub {
     owner = "KZDKM";
     repo = "hyprspace";
-    rev = "82bdb6720ef6163f0b10b49ba49702f0bde815d8";
-    hash = "sha256-qs8I5gBib+RLNGYa9om36VivHVrrisJDlZ4EnXNA6OQ=";
+    rev = "0a82e3724f929de8ad8fb04d2b7fa128493f24f7";
+    hash = "sha256-rTItuAWpzICMREF8Ww8cK4hYgNMRXJ4wjkN0akLlaWE=";
   };
 
   dontUseCmakeConfigure = true;
