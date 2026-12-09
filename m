From: "Noctiro" <49872497+noctiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: use alsa-lib-with-plugins in runtimeLibs
Date: Wed, 09 Dec 2026 06:32:44 +0000
Message-ID: <599707.patch.1200a627e632@nixpkgs.nixlore.dev>
In-Reply-To: <599707@nixpkgs.nixlore.dev>
References: <599707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599707/commits/1200a627e632965afd7e30ad537cc727e9f2d200
X-GitHub-Login: noctiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prismlauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index cd9e038f868b..335b1852f9a1 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -1,6 +1,6 @@
 {
   addDriverRunpath,
-  alsa-lib,
+  alsa-lib-with-plugins,
   flite,
   gamemode,
   glfw3-minecraft,
@@ -96,7 +96,7 @@ symlinkJoin {
         sdl3
 
         ## openal
-        alsa-lib
+        alsa-lib-with-plugins
         libjack2
         libpulseaudio
         pipewire
