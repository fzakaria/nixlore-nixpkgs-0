From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prismlauncher: add sdl3 to wrapper
Date: Fri, 06 Nov 2026 15:26:25 +0000
Message-ID: <584051.patch.8c224326c00d@nixpkgs.nixlore.dev>
In-Reply-To: <584051@nixpkgs.nixlore.dev>
References: <584051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584051/commits/8c224326c00d16b8d9e1d92c119430d8de0844e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL3 is now used in game versions >= 26.3, and can be substituted with a
native replacement

(cherry picked from commit 235b4b3670c58c1cc06d3d7d5f3aedf0ce3daa26)
---
 pkgs/by-name/pr/prismlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index ec5a189be201..466a4360aeef 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -23,6 +23,7 @@
   pciutils,
   pipewire,
   prismlauncher-unwrapped,
+  sdl3,
   stdenv,
   symlinkJoin,
   udev,
@@ -90,6 +91,7 @@ symlinkJoin {
         ## native versions
         glfw3-minecraft
         openal
+        sdl3
 
         ## openal
         alsa-lib
