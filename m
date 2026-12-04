From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hypr-dynamic-cursors: 0-unstable-2026-10-05 -> 0-unstable-2026-11-30
Date: Fri, 04 Dec 2026 20:32:07 +0000
Message-ID: <597640.patch.fc7fc44eddc5@nixpkgs.nixlore.dev>
In-Reply-To: <597640@nixpkgs.nixlore.dev>
References: <597640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597640/commits/fc7fc44eddc51dec8e7dd0d5c2dbd26c9394c87d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index 8412f33f5f9b..43e17511fd17 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -7,13 +7,13 @@
 
 mkHyprlandPlugin {
   pluginName = "hypr-dynamic-cursors";
-  version = "0-unstable-2026-10-05";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "VirtCode";
     repo = "hypr-dynamic-cursors";
-    rev = "2a8d0b735328d874a78ca93b2f201649f712a74a";
-    hash = "sha256-PSt/SRtemvsoGYNFJ7YLiXGxT8EJe3AhmGwt5Vt79aA=";
+    rev = "2749c9d2c4377a3bb8d37bb3358c7f11fb77f2d2";
+    hash = "sha256-IKmqNsXRiaG5dMMYn7+cGZdLRS5/ihnyA+57mKa/tKU=";
   };
 
   dontUseCmakeConfigure = true;
