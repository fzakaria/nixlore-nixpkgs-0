From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: remove SDL team from maintainers
Date: Sun, 06 Dec 2026 11:01:05 +0000
Message-ID: <598280.patch.8d15340942b9@nixpkgs.nixlore.dev>
In-Reply-To: <598280@nixpkgs.nixlore.dev>
References: <598280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598280/commits/8d15340942b90b792878380d0381ed5e3a11c24d
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restrict the SDL team scope to libraries officially released by the
libsdl-org.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/SDL2_Pango/package.nix   | 1 -
 pkgs/by-name/sd/SDL2_gfx/package.nix     | 1 -
 pkgs/by-name/sd/SDL2_sound/package.nix   | 1 -
 pkgs/by-name/sd/SDL_audiolib/package.nix | 1 -
 pkgs/by-name/sd/SDL_gfx/package.nix      | 1 -
 pkgs/by-name/sd/SDL_sound/package.nix    | 1 -
 6 files changed, 6 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_Pango/package.nix b/pkgs/by-name/sd/SDL2_Pango/package.nix
index f3ab9dca5fc9..c102d986cc66 100644
--- a/pkgs/by-name/sd/SDL2_Pango/package.nix
+++ b/pkgs/by-name/sd/SDL2_Pango/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for graphically rendering internationalized and tagged text in SDL2 using TrueType fonts";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
-    teams = [ lib.teams.sdl ];
     inherit (SDL2.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/sd/SDL2_gfx/package.nix b/pkgs/by-name/sd/SDL2_gfx/package.nix
index ba1eebb4773f..ceac8aa7b271 100644
--- a/pkgs/by-name/sd/SDL2_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL2_gfx/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
       written in plain C and can be used in C++ code.
     '';
     license = lib.licenses.zlib;
-    teams = [ lib.teams.sdl ];
     pkgConfigModules = [ "SDL2_gfx" ];
     inherit (SDL2.meta) platforms;
   };
diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
index e6255af53d08..12d342093919 100644
--- a/pkgs/by-name/sd/SDL2_sound/package.nix
+++ b/pkgs/by-name/sd/SDL2_sound/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
       artistic1
       lgpl21Only
     ];
-    teams = [ lib.teams.sdl ];
     homepage = "https://www.icculus.org/SDL_sound/";
   };
 })
diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
index 3d570de6fd3c..cf6c4d64fc3f 100644
--- a/pkgs/by-name/sd/SDL_audiolib/package.nix
+++ b/pkgs/by-name/sd/SDL_audiolib/package.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Audio decoding, resampling and mixing library for SDL";
     homepage = "https://github.com/realnc/SDL_audiolib";
     license = lib.licenses.lgpl3Plus;
-    teams = [ lib.teams.sdl ];
     inherit (SDL2.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/sd/SDL_gfx/package.nix b/pkgs/by-name/sd/SDL_gfx/package.nix
index 1e9f3d0097c9..6963ca5c8085 100644
--- a/pkgs/by-name/sd/SDL_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL_gfx/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
       written in plain C and can be used in C++ code.
     '';
     license = lib.licenses.zlib;
-    teams = [ lib.teams.sdl ];
     inherit (SDL.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/sd/SDL_sound/package.nix b/pkgs/by-name/sd/SDL_sound/package.nix
index 5491af3672fd..fe36a60b6b7f 100644
--- a/pkgs/by-name/sd/SDL_sound/package.nix
+++ b/pkgs/by-name/sd/SDL_sound/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.icculus.org/SDL_sound/";
     description = "SDL sound library";
     license = lib.licenses.lgpl21Plus;
-    teams = [ lib.teams.sdl ];
     mainProgram = "playsound";
     inherit (SDL.meta) platforms;
   };
