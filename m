From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: remove extra dependencies
Date: Mon, 02 Nov 2026 19:27:35 +0000
Message-ID: <582368.patch.8180c68447f4@nixpkgs.nixlore.dev>
In-Reply-To: <582368@nixpkgs.nixlore.dev>
References: <582368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582368/commits/8180c68447f41229ac29509d239d3090d6bca672
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 461c223602e7..2530be25e12a 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -39,7 +39,6 @@
   cargo,
   fast-float,
   ffmpeg,
-  fmt,
   fontconfig,
   rustPlatform,
   rustc,
@@ -155,7 +154,6 @@ stdenv.mkDerivation (finalAttrs: {
     cpptrace
     fast-float
     ffmpeg
-    fmt
     fontconfig
     harfbuzz
     libavif
@@ -180,7 +178,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
     openssl
     qt6Packages.qtbase
-    qt6Packages.qtpositioning
     sdl3
     simdutf
     (skia.overrideAttrs (prev: {
@@ -210,6 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio.dev
     glib
     libdrm
+    qt6Packages.qtpositioning
     qt6Packages.qtwayland
     vulkan-headers
     vulkan-loader
