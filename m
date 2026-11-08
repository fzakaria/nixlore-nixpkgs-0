From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprspace: update for Hyprland 0.57
Date: Sun, 08 Nov 2026 21:04:11 +0000
Message-ID: <585111.patch.714508acd556@nixpkgs.nixlore.dev>
In-Reply-To: <585111@nixpkgs.nixlore.dev>
References: <585111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585111/commits/714508acd5562fa396e0751b1fc41b058173895e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 .../window-managers/hyprwm/hyprland-plugins/hyprspace.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
index 905282ed8dd2..b05a6e6fe71f 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
@@ -7,13 +7,13 @@
 
 mkHyprlandPlugin {
   pluginName = "hyprspace";
-  version = "0-unstable-2026-05-28";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "KZDKM";
     repo = "hyprspace";
-    rev = "c109256f5a79a8694acd6176971c4a273d32264c";
-    hash = "sha256-q+5ETwj+oiZBT9j6/huwB8nwV4nbZdZmCrchL2E7tDQ=";
+    rev = "258b7b8bcea177e99da74946cf5cddd1dfe0e1ab";
+    hash = "sha256-ElVikNNXsbGHTn1ZuhIBwleF2YIXqV6kKrAKz3WGlIY=";
   };
 
   dontUseCmakeConfigure = true;
