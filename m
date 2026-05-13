From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyprlandPlugins/hyprland-plugins: 0.53.0 -> 0.55.0
Date: Wed, 13 May 2026 08:22:32 +0000
Message-ID: <519692.patch.74681567f66e@nixpkgs.nixlore.dev>
In-Reply-To: <519692@nixpkgs.nixlore.dev>
References: <519692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519692/commits/74681567f66eca1ac6e93bc31b782df311201983
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hyprland-plugins.nix         | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix
index 079508f4262f..042337749148 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprland-plugins.nix
@@ -13,13 +13,13 @@ let
             mkHyprlandPlugin,
           }:
           let
-            version = "0.53.0";
+            version = "0.55.0";
 
             hyprland-plugins-src = fetchFromGitHub {
               owner = "hyprwm";
               repo = "hyprland-plugins";
               tag = "v${version}";
-              hash = "sha256-BSRT1Uu1ot4WfMfZc6KW0nwpmt2xl9wpUqmH/JoMTfk=";
+              hash = "sha256-WMUJ7tyw/9QbKUyRzLndEQSqX05fQLmFlRdMAmPD7tI=";
             };
           in
           mkHyprlandPlugin {
@@ -41,12 +41,7 @@ let
         borders-plus-plus = "multiple borders";
         csgo-vulkan-fix = "CS:GO/CS2 Vulkan fix";
         hyprbars = "window title";
-        hyprexpo = "workspaces overview";
         hyprfocus = "flashfocus";
-        hyprscrolling = "scrolling layout";
-        hyprtrails = "smooth trails behind moving windows";
-        hyprwinwrap = "xwinwrap-like";
-        xtra-dispatchers = "extra dispatchers";
       };
 in
 hyprland-plugins
