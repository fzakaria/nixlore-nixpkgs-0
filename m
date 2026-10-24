From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swayimg: refactor
Date: Sat, 24 Oct 2026 15:57:23 +0000
Message-ID: <578361.patch.c0e3d3b90177@nixpkgs.nixlore.dev>
In-Reply-To: <578361@nixpkgs.nixlore.dev>
References: <578361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578361/commits/c0e3d3b9017705135d30c01ea7623967f547c6af
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayimg/package.nix | 64 ++++++++++++++---------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix
index 30ccfd7900bb..0c53b908941e 100644
--- a/pkgs/by-name/sw/swayimg/package.nix
+++ b/pkgs/by-name/sw/swayimg/package.nix
@@ -2,36 +2,36 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  wayland,
-  wayland-protocols,
-  json_c,
-  libxkbcommon,
+  bash-completion,
   exiv2,
+  ffmpeg,
   fontconfig,
   giflib,
-  ffmpeg,
+  json_c,
+  libavif,
+  libdrm,
   libheif,
   libjpeg,
-  libwebp,
-  libtiff,
-  librsvg,
-  libpng,
   libjxl,
-  libavif,
-  libsixel,
+  libpng,
   libraw,
-  libdrm,
+  librsvg,
+  libsixel,
+  libtiff,
+  libwebp,
+  libxkbcommon,
   luajit,
+  meson,
+  minizip-ng,
+  ninja,
+  nix-update-script,
   openexr,
   openjpeg,
-  bash-completion,
+  pkg-config,
   testers,
-  nix-update-script,
-  minizip-ng,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -64,29 +64,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bash-completion
-    wayland
-    wayland-protocols
-    json_c
-    libxkbcommon
     exiv2
+    ffmpeg
     fontconfig
     giflib
-    ffmpeg
+    json_c
+    libavif
+    libdrm
     libheif
     libjpeg
-    libwebp
-    libtiff
-    librsvg
-    libpng
     libjxl
-    libavif
-    libsixel
+    libpng
     libraw
-    libdrm
+    librsvg
+    libsixel
+    libtiff
+    libwebp
+    libxkbcommon
     luajit
+    minizip-ng
     openexr
     openjpeg
-    minizip-ng
+    wayland
+    wayland-protocols
   ];
 
   passthru = {
