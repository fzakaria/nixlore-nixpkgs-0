From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treewide: rename SDL_compat -> sdl12-compat
Date: Tue, 19 May 2026 17:07:59 +0000
Message-ID: <522006.patch.300732dab6fd@nixpkgs.nixlore.dev>
In-Reply-To: <522006@nixpkgs.nixlore.dev>
References: <522006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522006/commits/300732dab6fd4346261dd0e160e3160527556568
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackvoxel/package.nix  | 4 ++--
 pkgs/by-name/op/openxcom/package.nix    | 4 ++--
 pkgs/by-name/sd/sdl2-compat/package.nix | 4 ++--
 pkgs/by-name/sd/sdl3/package.nix        | 6 +++---
 pkgs/by-name/st/stardust/package.nix    | 6 +++---
 pkgs/by-name/za/zandronum/package.nix   | 4 ++--
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
index 24428ad8a363..38cc6aac3f77 100644
--- a/pkgs/by-name/bl/blackvoxel/package.nix
+++ b/pkgs/by-name/bl/blackvoxel/package.nix
@@ -5,7 +5,7 @@
   makeDesktopItem,
   imagemagick,
   glew_1_10,
-  SDL_compat,
+  sdl12-compat,
   nix-update-script,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glew_1_10
-    SDL_compat
+    sdl12-compat
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/op/openxcom/package.nix b/pkgs/by-name/op/openxcom/package.nix
index 275c1191ef8c..74b756d4fcad 100644
--- a/pkgs/by-name/op/openxcom/package.nix
+++ b/pkgs/by-name/op/openxcom/package.nix
@@ -7,7 +7,7 @@
   libGL,
   openssl,
   pkg-config,
-  SDL_compat,
+  sdl12-compat,
   SDL_image,
   SDL_mixer,
   SDL_gfx,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     boost
     libGL
     libGLU
-    SDL_compat
+    sdl12-compat
     SDL_gfx
     SDL_image
     SDL_mixer
diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index f68091696bc5..fa034da7adf4 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -17,7 +17,7 @@
   SDL2_sound,
   SDL2_mixer,
   SDL2_image,
-  SDL_compat,
+  sdl12-compat,
   ffmpeg,
   qemu,
 
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
       inherit
-        SDL_compat
+        sdl12-compat
         SDL2_ttf
         SDL2_net
         SDL2_gfx
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index d9cd79bf5dc9..44e92c97422f 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -40,7 +40,7 @@
   wayland-scanner,
   zenity,
   # for passthru.tests
-  SDL_compat,
+  sdl12-compat,
   sdl2-compat,
   sdl3-image,
   sdl3-ttf,
@@ -238,11 +238,11 @@ stdenv.mkDerivation (finalAttrs: {
     });
 
     tests =
-      SDL_compat.tests
+      sdl12-compat.tests
       // sdl2-compat.tests
       // {
         inherit
-          SDL_compat
+          sdl12-compat
           sdl2-compat
           sdl3-image
           sdl3-ttf
diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index 2066ae3f68e2..a84d4c63ab4f 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -5,7 +5,7 @@
   zlib,
   libtiff,
   libxml2,
-  SDL_compat,
+  sdl12-compat,
   libx11,
   libxi,
   libxmu,
@@ -27,14 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    SDL_compat
+    sdl12-compat
     libxml2
   ];
   buildInputs = [
     zlib
     libtiff
     libxml2
-    SDL_compat
+    sdl12-compat
     libx11
     libxi
     libxmu
diff --git a/pkgs/by-name/za/zandronum/package.nix b/pkgs/by-name/za/zandronum/package.nix
index 7cf331bc8468..91d4f57ab137 100644
--- a/pkgs/by-name/za/zandronum/package.nix
+++ b/pkgs/by-name/za/zandronum/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
   callPackage,
   soundfont-fluid,
-  SDL_compat,
+  sdl12-compat,
   libGL,
   libopus,
   glew,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     bzip2
     zlib
-    SDL_compat
+    sdl12-compat
     libjpeg
     sqlite
     game-music-emu
