From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] various: rename references from libXaw to libxaw
Date: Thu, 05 Feb 2026 21:15:58 +0000
Message-ID: <487427.patch.070e26c60402@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/070e26c604021e89b7a34e0567c38b03c5da331f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/emacs/make-emacs.nix | 4 ++--
 pkgs/applications/editors/vim/full.nix         | 4 ++--
 pkgs/by-name/au/autocutsel/package.nix         | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix        | 4 ++--
 pkgs/by-name/da/darcnes/package.nix            | 4 ++--
 pkgs/by-name/gp/gpsd/package.nix               | 4 ++--
 pkgs/by-name/gr/groff/package.nix              | 4 ++--
 pkgs/by-name/li/libngspice/package.nix         | 4 ++--
 pkgs/by-name/na/nas/package.nix                | 4 ++--
 pkgs/by-name/ne/nethack/package.nix            | 4 ++--
 pkgs/by-name/si/sil/package.nix                | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix             | 4 ++--
 pkgs/by-name/x3/x3270/package.nix              | 4 ++--
 pkgs/by-name/xa/xawtv/package.nix              | 4 ++--
 pkgs/by-name/xb/xboard/package.nix             | 4 ++--
 pkgs/by-name/xb/xbomb/package.nix              | 4 ++--
 pkgs/by-name/xc/xconq/package.nix              | 4 ++--
 pkgs/by-name/xc/xcruiser/package.nix           | 4 ++--
 pkgs/by-name/xe/xedit/package.nix              | 4 ++--
 pkgs/by-name/xf/xfig/package.nix               | 4 ++--
 pkgs/by-name/xs/xsok/package.nix               | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix              | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix           | 4 ++--
 pkgs/development/compilers/gcl/default.nix     | 4 ++--
 pkgs/development/libraries/ogre/default.nix    | 4 ++--
 pkgs/tools/graphics/gnuplot/default.nix        | 4 ++--
 26 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index f9e5c7367dcd..cf3e020bf5b7 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -30,7 +30,7 @@
   harfbuzz,
   imagemagick,
   jansson,
-  libXaw,
+  libxaw,
   libXcursor,
   libXft,
   libXi,
@@ -335,7 +335,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withX [
     Xaw3d
     giflib
-    libXaw
+    libxaw
     libXpm
     libXrandr
     libjpeg
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 6c782ae019b9..38663a7debf2 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -21,7 +21,7 @@
   libsm,
   libXpm,
   libXt,
-  libXaw,
+  libxaw,
   libxau,
   libXmu,
   libsodium,
@@ -183,7 +183,7 @@ stdenv.mkDerivation {
     libXext
     libXpm
     libXt
-    libXaw
+    libxaw
     libxau
     libXmu
   ]
diff --git a/pkgs/by-name/au/autocutsel/package.nix b/pkgs/by-name/au/autocutsel/package.nix
index 335b77118e38..9a38dbb09557 100644
--- a/pkgs/by-name/au/autocutsel/package.nix
+++ b/pkgs/by-name/au/autocutsel/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXaw,
+  libxaw,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXaw
+    libxaw
   ];
   installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 7cd6a9b00807..add750491586 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -21,7 +21,7 @@
   ncompress,
   mkfontdir,
   tcl,
-  libXaw,
+  libxaw,
   libxcrypt,
   glibcLocales,
   autoPatchelfHook,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXdmcp
     libXScrnSaver
     tcl
-    libXaw
+    libxaw
     mksh
     libxcrypt
     libXpm
diff --git a/pkgs/by-name/da/darcnes/package.nix b/pkgs/by-name/da/darcnes/package.nix
index 5fff3d26ce1e..893552456ab8 100644
--- a/pkgs/by-name/da/darcnes/package.nix
+++ b/pkgs/by-name/da/darcnes/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXt,
   libXext,
-  libXaw,
+  libxaw,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libXt
     libXext
-    libXaw
+    libxaw
   ];
   installPhase = "install -Dt $out/bin darcnes";
 
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index 9cbb3e3c2a85..360d18767ad7 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -21,7 +21,7 @@
   libx11,
   libXt,
   libXpm,
-  libXaw,
+  libxaw,
   libXext,
   gobject-introspection,
   pango,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-glib
     gdk-pixbuf
     libx11
-    libXaw
+    libxaw
     libXext
     libXpm
     libXt
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index ee3b6016c96f..bb0161c27140 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -7,7 +7,7 @@
   ghostscript,
   gawk,
   libx11,
-  libXaw,
+  libxaw,
   libXt,
   libXmu, # for postscript and html output
   enableHtml ? false,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     ghostscript
     gawk
     libx11
-    libXaw
+    libxaw
     libXt
     libXmu
   ]
diff --git a/pkgs/by-name/li/libngspice/package.nix b/pkgs/by-name/li/libngspice/package.nix
index 8ea656c325cc..6adca2c57c8c 100644
--- a/pkgs/by-name/li/libngspice/package.nix
+++ b/pkgs/by-name/li/libngspice/package.nix
@@ -6,7 +6,7 @@
   bison,
   fftw,
   withNgshared ? true,
-  libXaw,
+  libxaw,
   libXext,
   llvmPackages,
   readline,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ]
   ++ lib.optionals (!withNgshared) [
-    libXaw
+    libxaw
     libXext
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/na/nas/package.nix b/pkgs/by-name/na/nas/package.nix
index 65c27bd7f875..81b4db71b868 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -7,7 +7,7 @@
   gccmakedep,
   imake,
   libxau,
-  libXaw,
+  libxaw,
   libXext,
   libXpm,
   libXt,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxau
-    libXaw
+    libxaw
     libXext
     libXpm
     libXt
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 4f1f7b44ccc2..8c8434847394 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -12,7 +12,7 @@
   buildPackages,
   x11Mode ? false,
   qtMode ? false,
-  libXaw,
+  libxaw,
   libXext,
   libXpm,
   bdftopcf,
@@ -76,7 +76,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
     ncurses
   ]
   ++ lib.optionals x11Mode [
-    libXaw
+    libxaw
     libXext
     libXpm
   ]
diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index 351aa9e5c14e..bb17e74b8a7a 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -5,7 +5,7 @@
   fetchzip,
   ncurses,
   libx11,
-  libXaw,
+  libxaw,
   libXt,
   libXext,
   libXmu,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     ncurses
     libx11
-    libXaw
+    libxaw
     libXt
     libXext
     libXmu
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 0d0bd5728e5d..624cc7f74260 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -8,7 +8,7 @@
   gccmakedep,
   libXt,
   libXmu,
-  libXaw,
+  libxaw,
   libXext,
   libsm,
   libice,
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     xorgproto
     libXt
     libXmu
-    libXaw
+    libxaw
     libXext
     libsm
     libice
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index a595e8ec32f5..ebdc23addc39 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -7,7 +7,7 @@
   expat,
   libx11,
   libXt,
-  libXaw,
+  libxaw,
   libXmu,
   bdftopcf,
   mkfontdir,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     libx11
     libXt
-    libXaw
+    libxaw
     libXmu
     bdftopcf
     mkfontdir
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 00025501e149..58dfba9b8fd6 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -12,7 +12,7 @@
   xorgproto,
   libv4l,
   libfs,
-  libXaw,
+  libxaw,
   libXpm,
   libXext,
   libsm,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     alsa-lib
     aalib
-    libXaw
+    libxaw
     libXpm
     libXext
     libsm
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 1c51bf51383a..803df69f0bc8 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -6,7 +6,7 @@
   libx11,
   xorgproto,
   libXt,
-  libXaw,
+  libxaw,
   libsm,
   libice,
   libXmu,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorgproto
     libXt
-    libXaw
+    libxaw
     libsm
     libice
     libXmu
diff --git a/pkgs/by-name/xb/xbomb/package.nix b/pkgs/by-name/xb/xbomb/package.nix
index 1038deda5ae1..db4863dede5e 100644
--- a/pkgs/by-name/xb/xbomb/package.nix
+++ b/pkgs/by-name/xb/xbomb/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXaw,
+  libxaw,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXaw
+    libxaw
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index c12977e76cf8..5e6c3f56b674 100644
--- a/pkgs/by-name/xc/xconq/package.nix
+++ b/pkgs/by-name/xc/xconq/package.nix
@@ -6,7 +6,7 @@
   xorgproto,
   libx11,
   libXmu,
-  libXaw,
+  libxaw,
   libXt,
   tcl,
   tk,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libx11
     libXmu
-    libXaw
+    libxaw
     libXt
     tcl
     tk
diff --git a/pkgs/by-name/xc/xcruiser/package.nix b/pkgs/by-name/xc/xcruiser/package.nix
index e37436dc7552..82d0b772d4bd 100644
--- a/pkgs/by-name/xc/xcruiser/package.nix
+++ b/pkgs/by-name/xc/xcruiser/package.nix
@@ -5,7 +5,7 @@
   gccmakedep,
   imake,
   libXt,
-  libXaw,
+  libxaw,
   libXpm,
   libXext,
   copyDesktopItems,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libXt
-    libXaw
+    libxaw
     libXpm
     libXext
   ];
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 091596c69031..8a5fb5fa7d71 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   util-macros,
   libx11,
-  libXaw,
+  libxaw,
   libXmu,
   libXt,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXaw
+    libxaw
     libXmu
     libXt
   ];
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index fd2e3ca1b263..6838533ee7bd 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -10,7 +10,7 @@
   libXi,
   libXp,
   Xaw3d,
-  libXaw,
+  libxaw,
   libXft,
   fig2dev,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libXi
     libXp
     Xaw3d
-    libXaw
+    libxaw
     libXft
   ];
 
diff --git a/pkgs/by-name/xs/xsok/package.nix b/pkgs/by-name/xs/xsok/package.nix
index a28d7eb8c254..964e224090b1 100644
--- a/pkgs/by-name/xs/xsok/package.nix
+++ b/pkgs/by-name/xs/xsok/package.nix
@@ -5,7 +5,7 @@
   libx11,
   imake,
   libXt,
-  libXaw,
+  libxaw,
   libXpm,
   libXext,
   withNethackLevels ? true,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXt
-    libXaw
+    libxaw
     libXpm
     libXext
   ];
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 84c65b6f53e1..5547a86b0ce1 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libXt,
-  libXaw,
+  libxaw,
   libXtst,
   libXi,
   libXpm,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libXt
-    libXaw
+    libxaw
     libXtst
     xorgproto
     libXi
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 82921f77ad79..55a8e39345c4 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libx11,
   libxau,
-  libXaw,
+  libxaw,
   libXdmcp,
   libXext,
   libXfixes,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     libGLU
     libx11
     libxau
-    libXaw
+    libxaw
     libXdmcp
     libXext
     libXfixes
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 0af447c1bf42..43aef9d7d085 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -15,7 +15,7 @@
   gmp,
   libXext,
   libXt,
-  libXaw,
+  libxaw,
   libXmu,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libXi
     libXext
     libXt
-    libXaw
+    libxaw
     libXmu
     zlib
     which
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 1a1e05086cce..55e3059a86dc 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -19,7 +19,7 @@
   libice,
   libsm,
   libx11,
-  libXaw,
+  libxaw,
   libXmu,
   libXrandr,
   libXrender,
@@ -87,7 +87,7 @@ let
         libice
         libsm
         libx11
-        libXaw
+        libxaw
         libXmu
         libXrandr
         libXrender
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 571a71418577..950652d1971c 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -20,7 +20,7 @@
   libx11,
   libXt,
   libXpm,
-  libXaw,
+  libxaw,
   aquaterm ? false,
   withWxGTK ? false,
   wxGTK32,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     libx11
     libXpm
     libXt
-    libXaw
+    libxaw
   ]
   ++ lib.optionals withQt [
     qtbase
