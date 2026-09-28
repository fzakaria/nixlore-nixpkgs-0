From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prismlauncher: add sdl3 to wrapper
Date: Mon, 28 Sep 2026 23:36:23 +0000
Message-ID: <568055.patch.235b4b3670c5@nixpkgs.nixlore.dev>
In-Reply-To: <568055@nixpkgs.nixlore.dev>
References: <568055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568055/commits/235b4b3670c58c1cc06d3d7d5f3aedf0ce3daa26
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL3 is now used in game versions >= 26.3, and can be substituted with a
native replacement
---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 4b1143b8dccc..8d3b3003211a 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -24,6 +24,7 @@
   pciutils,
   pipewire,
   prismlauncher-unwrapped,
+  sdl3,
   stdenv,
   symlinkJoin,
   udev,
@@ -91,6 +92,7 @@ symlinkJoin {
         ## native versions
         glfw3-minecraft
         openal
+        sdl3
 
         ## openal
         alsa-lib
