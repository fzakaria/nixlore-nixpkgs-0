From: "Sewer56" <sewer56lol@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hypr-dynamic-cursors: 0-unstable-2025-07-19 -> 0-unstable-2025-09-01
Date: Sun, 14 Sep 2025 01:16:35 +0000
Message-ID: <442786.patch.6ac8af12a215@nixpkgs.nixlore.dev>
In-Reply-To: <442786@nixpkgs.nixlore.dev>
References: <442786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442786/commits/6ac8af12a21524d1a0ef93cdf8a3e7af4990b8d1
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index 75f9805ec204..27232ae5de20 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -8,13 +8,13 @@
 
 mkHyprlandPlugin hyprland {
   pluginName = "hypr-dynamic-cursors";
-  version = "0-unstable-2025-07-19";
+  version = "0-unstable-2025-09-01";
 
   src = fetchFromGitHub {
     owner = "VirtCode";
     repo = "hypr-dynamic-cursors";
-    rev = "d6eb0b798c9b07f7f866647c8eb1d75a930501be";
-    hash = "sha256-Yd5oSg1gS/mwobd5YFrLC3I4bar/cSGNGuIvxF3UeHE=";
+    rev = "0e11ed12dbd4d0c62b362dda2559c2e374814d56";
+    hash = "sha256-2JQ/KxMEVDjauaFU62T0udjKXKSiCyKO5frjVf4b4A8=";
   };
 
   dontUseCmakeConfigure = true;
