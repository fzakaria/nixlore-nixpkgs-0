From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] various: rename references from libXt to libxt
Date: Thu, 05 Feb 2026 21:16:18 +0000
Message-ID: <487427.patch.ace8e154a1a4@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/ace8e154a1a48013d66848723b6a9d23e6ed42c2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/graphics/ImageMagick/6.x.nix              | 4 ++--
 pkgs/applications/graphics/ImageMagick/default.nix          | 4 ++--
 pkgs/applications/networking/browsers/palemoon/bin.nix      | 4 ++--
 pkgs/applications/science/math/R/default.nix                | 6 +++---
 .../terminal-emulators/rxvt-unicode/default.nix             | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/by-name/al/alliance/package.nix                        | 4 ++--
 pkgs/by-name/ba/baudline/package.nix                        | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/da/darcnes/package.nix                         | 4 ++--
 pkgs/by-name/dd/ddd/package.nix                             | 4 ++--
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix           | 4 ++--
 pkgs/by-name/em/emboss/package.nix                          | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/f3/f3d/package.nix                             | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/fv/fvwm2/package.nix                           | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/gi/gifsicle/package.nix                        | 4 ++--
 pkgs/by-name/gl/gle/package.nix                             | 4 ++--
 pkgs/by-name/gp/gpsd/package.nix                            | 4 ++--
 pkgs/by-name/gr/groff/package.nix                           | 4 ++--
 pkgs/by-name/ic/icon-lang/package.nix                       | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                         | 4 ++--
 pkgs/by-name/je/jed/package.nix                             | 4 ++--
 pkgs/by-name/ke/keyspersecond/package.nix                   | 4 ++--
 pkgs/by-name/li/links2/package.nix                          | 4 ++--
 pkgs/by-name/li/listres/package.nix                         | 2 +-
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix                 | 4 ++--
 pkgs/by-name/na/nas/package.nix                             | 4 ++--
 pkgs/by-name/ne/nedit/package.nix                           | 4 ++--
 pkgs/by-name/op/openmw/package.nix                          | 4 ++--
 pkgs/by-name/op/opensc/package.nix                          | 4 ++--
 pkgs/by-name/pc/pcl/package.nix                             | 4 ++--
 pkgs/by-name/pw/pwsafe/package.nix                          | 4 ++--
 pkgs/by-name/ra/ratpoison/package.nix                       | 4 ++--
 pkgs/by-name/re/remote-touchpad/package.nix                 | 4 ++--
 pkgs/by-name/rx/rxvt/package.nix                            | 4 ++--
 pkgs/by-name/si/sil/package.nix                             | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sp/spectrwm/package.nix                        | 4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix                    | 6 +++---
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/to/tor-browser/package.nix                     | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wi/wily/package.nix                            | 4 ++--
 pkgs/by-name/x3/x3270/package.nix                           | 4 ++--
 pkgs/by-name/xa/Xaw3d/package.nix                           | 4 ++--
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xbanish/package.nix                         | 4 ++--
 pkgs/by-name/xb/xbill/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xc/xconq/package.nix                           | 4 ++--
 pkgs/by-name/xc/xcruiser/package.nix                        | 4 ++--
 pkgs/by-name/xe/xearth/package.nix                          | 4 ++--
 pkgs/by-name/xe/xedit/package.nix                           | 4 ++--
 pkgs/by-name/xl/xloadimage/package.nix                      | 4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                       | 4 ++--
 pkgs/by-name/xo/xosd/package.nix                            | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                    | 4 ++--
 pkgs/by-name/xs/xsel/package.nix                            | 4 ++--
 pkgs/by-name/xs/xsok/package.nix                            | 4 ++--
 pkgs/by-name/xs/xsokoban/package.nix                        | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix                           | 6 +++---
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/by-name/xx/xxkb/package.nix                            | 4 ++--
 pkgs/by-name/xz/xzoom/package.nix                           | 4 ++--
 pkgs/by-name/ya/yabasic/package.nix                         | 4 ++--
 pkgs/development/compilers/gcl/default.nix                  | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/interpreters/clisp/default.nix             | 6 +++---
 pkgs/development/interpreters/supercollider/default.nix     | 4 ++--
 pkgs/development/libraries/allegro/5.nix                    | 4 ++--
 pkgs/development/libraries/allegro/default.nix              | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/development/python-modules/materialx/default.nix       | 4 ++--
 pkgs/development/python-modules/openusd/default.nix         | 4 ++--
 pkgs/development/tools/replay-io/default.nix                | 4 ++--
 pkgs/tools/graphics/gnuplot/default.nix                     | 4 ++--
 pkgs/tools/system/plan9port/default.nix                     | 6 +++---
 84 files changed, 172 insertions(+), 172 deletions(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index f42fb9b1016a..e2d251d93b99 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -20,7 +20,7 @@
   libxext,
   libsm,
   libxpm,
-  libXt,
+  libxt,
   libxaw,
   libxau,
   libxmu,
@@ -182,7 +182,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libxpm
-    libXt
+    libxt
     libxaw
     libxau
     libxmu
diff --git a/pkgs/applications/graphics/ImageMagick/6.x.nix b/pkgs/applications/graphics/ImageMagick/6.x.nix
index b9e2e9131d20..539291870208 100644
--- a/pkgs/applications/graphics/ImageMagick/6.x.nix
+++ b/pkgs/applications/graphics/ImageMagick/6.x.nix
@@ -11,7 +11,7 @@
   libX11Support ? !stdenv.hostPlatform.isMinGW,
   libx11,
   libXtSupport ? !stdenv.hostPlatform.isMinGW,
-  libXt,
+  libxt,
   fontconfigSupport ? true,
   fontconfig,
   freetypeSupport ? true,
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional libjpegSupport libjpeg
   ++ lib.optional lcms2Support lcms2
   ++ lib.optional libX11Support libx11
-  ++ lib.optional libXtSupport libXt
+  ++ lib.optional libXtSupport libxt
   ++ lib.optional libwebpSupport libwebp;
 
   doCheck = false; # fails 2 out of 76 tests
diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
index 8011e867e37e..6862b5461960 100644
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ b/pkgs/applications/graphics/ImageMagick/default.nix
@@ -11,7 +11,7 @@
   libX11Support ? !stdenv.hostPlatform.isMinGW,
   libx11,
   libXtSupport ? !stdenv.hostPlatform.isMinGW,
-  libXt,
+  libxt,
   fontconfigSupport ? true,
   fontconfig,
   freetypeSupport ? true,
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional libjpegSupport libjpeg
   ++ lib.optional lcms2Support lcms2
   ++ lib.optional libX11Support libx11
-  ++ lib.optional libXtSupport libXt
+  ++ lib.optional libXtSupport libxt
   ++ lib.optional libwebpSupport libwebp
   ++ lib.optional fftwSupport fftw;
 
diff --git a/pkgs/applications/networking/browsers/palemoon/bin.nix b/pkgs/applications/networking/browsers/palemoon/bin.nix
index a317577efc0e..c81fea5eb958 100644
--- a/pkgs/applications/networking/browsers/palemoon/bin.nix
+++ b/pkgs/applications/networking/browsers/palemoon/bin.nix
@@ -13,7 +13,7 @@
   withGTK3 ? true,
   gtk3,
   libglvnd,
-  libXt,
+  libxt,
   libpulseaudio,
   makeDesktopItem,
   wrapGAppsHook3,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     dbus-glib
     gtk2-x11
-    libXt
+    libxt
     (lib.getLib stdenv.cc.cc)
   ]
   ++ lib.optionals withGTK3 [
diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 24ee6f0449f1..a59779aff60e 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -6,7 +6,7 @@
   gfortran,
   libx11,
   libxmu,
-  libXt,
+  libxt,
   libjpeg,
   libpng,
   libtiff,
@@ -75,8 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
     libx11
     libxmu
-    libXt
-    libXt
+    libxt
+    libxt
     libjpeg
     libpng
     libtiff
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index 760647eb04ff..431126826a55 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   makeDesktopItem,
   libx11,
-  libXt,
+  libxt,
   libxft,
   libxrender,
   libxext,
@@ -67,7 +67,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    libXt
+    libxt
     libxft
     ncurses # required to build the terminfo file
     fontconfig
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 8e25938559cb..4a7392e6d4a3 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -94,7 +94,7 @@
   x11Support ? true,
   libx11,
   xorgproto,
-  libXt,
+  libxt,
   libxmu,
   libxext,
   libxinerama,
@@ -352,7 +352,7 @@ stdenv.mkDerivation (
     ++ lib.optionals x11Support [
       libx11
       xorgproto
-      libXt
+      libxt
       libxmu
       libxext.dev
       libxdmcp
diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index 1aff3af4788b..a2d43b1f74f9 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -5,7 +5,7 @@
   xorgproto,
   motif,
   libx11,
-  libXt,
+  libxt,
   libxpm,
   bison,
   flex,
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     xorgproto
     motif
     libx11
-    libXt
+    libxt
     libxpm
     bison
   ];
diff --git a/pkgs/by-name/ba/baudline/package.nix b/pkgs/by-name/ba/baudline/package.nix
index 135586f86ac5..ceb2e830f23d 100644
--- a/pkgs/by-name/ba/baudline/package.nix
+++ b/pkgs/by-name/ba/baudline/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libxmu,
-  libXt,
+  libxt,
   libx11,
   libxext,
   libXxf86vm,
@@ -14,7 +14,7 @@
 let
   rpath = lib.makeLibraryPath [
     libxmu
-    libXt
+    libxt
     libx11
     libxext
     libXxf86vm
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 87ae99cd0599..9523f084119d 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -7,7 +7,7 @@
   mksh,
   perl,
   libxinerama,
-  libXt,
+  libxt,
   libxext,
   libtirpc,
   motif,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxinerama
-    libXt
+    libxt
     libxext
     libtirpc
     motif
diff --git a/pkgs/by-name/da/darcnes/package.nix b/pkgs/by-name/da/darcnes/package.nix
index af126c236ca6..4a0dd84c52c6 100644
--- a/pkgs/by-name/da/darcnes/package.nix
+++ b/pkgs/by-name/da/darcnes/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXt,
+  libxt,
   libxext,
   libxaw,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXt
+    libxt
     libxext
     libxaw
   ];
diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index 444a5ad17c89..e870f0d26220 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -7,7 +7,7 @@
   motif,
   ncurses,
   libx11,
-  libXt,
+  libxt,
   gdb,
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     motif
     ncurses
     libx11
-    libXt
+    libxt
   ];
 
   # ioctl is not found without this flag. fixed in next release
diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index 2fa162340ee2..cbd620ec8f07 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -5,7 +5,7 @@
   freetype,
   libx11,
   libxi,
-  libXt,
+  libxt,
   libxft,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libxi
-    libXt
+    libxt
     libxft
   ];
   # build fails when run in parallel
diff --git a/pkgs/by-name/em/emboss/package.nix b/pkgs/by-name/em/emboss/package.nix
index c8b40220fd6f..28155d4376bd 100644
--- a/pkgs/by-name/em/emboss/package.nix
+++ b/pkgs/by-name/em/emboss/package.nix
@@ -7,7 +7,7 @@
   libharu,
   libx11,
   libpng,
-  libXt,
+  libxt,
   zlib,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libharu
     libpng
     libx11
-    libXt
+    libxt
     zlib
   ];
 
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index aa68d7d1d44a..07de98eca837 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -13,7 +13,7 @@
   libxi,
   libxmu,
   libxext,
-  libXt,
+  libxt,
   libsm,
   libice,
   libpng,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxmu
     libxext
-    libXt
+    libxt
     libsm
     libice
     libpng
diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 9c31664fdfca..600548ae87c1 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -6,7 +6,7 @@
   cmake,
   help2man,
   gzip,
-  libXt,
+  libxt,
   openusd,
   onetbb,
   vtk,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     python3Packages.pybind11
   ]
   ++ lib.optionals withUsd [
-    libXt
+    libxt
     openusd
     onetbb
   ];
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 1aa5bc8d8f88..52e11166b4d8 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -18,7 +18,7 @@
   libxext,
   libxi,
   libxmu,
-  libXt,
+  libxt,
   simgear,
   zlib,
   boost,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     libxext
     libxi
     libxmu
-    libXt
+    libxt
     (simgear.override { openscenegraph = openscenegraph; })
     zlib
     boost
diff --git a/pkgs/by-name/fr/fricas/package.nix b/pkgs/by-name/fr/fricas/package.nix
index c98df5914a90..9eeadf410d0a 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -7,7 +7,7 @@
   libxpm,
   libice,
   libsm,
-  libXt,
+  libxt,
   libxau,
   libxdmcp,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxpm
     libice
     libsm
-    libXt
+    libxt
     libxau
     libxdmcp
   ];
diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 9f9333ae86be..1fab11c2c4bd 100644
--- a/pkgs/by-name/fv/fvwm2/package.nix
+++ b/pkgs/by-name/fv/fvwm2/package.nix
@@ -11,7 +11,7 @@
   libxft,
   libxinerama,
   libxpm,
-  libXt,
+  libxt,
   libpng,
   librsvg,
   libstroke,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxinerama
     libxpm
-    libXt
+    libxt
     libpng
     librsvg
     libxslt
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 2b7b30d8aaae..57e0fb1fd6a3 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -15,7 +15,7 @@
   libxinerama,
   libxpm,
   libxrandr,
-  libXt,
+  libxt,
   libevent,
   libintl,
   libpng,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxpm
     libxrandr
-    libXt
+    libxt
     libevent
     libintl
     libpng
diff --git a/pkgs/by-name/gi/gifsicle/package.nix b/pkgs/by-name/gi/gifsicle/package.nix
index 8cd68f6e7440..3ec03e9d824d 100644
--- a/pkgs/by-name/gi/gifsicle/package.nix
+++ b/pkgs/by-name/gi/gifsicle/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   xorgproto,
-  libXt,
+  libxt,
   libx11,
   gifview ? false,
   static ? stdenv.hostPlatform.isStatic,
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals gifview [
     xorgproto
-    libXt
+    libxt
     libx11
   ];
 
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index 589ea26a04b2..aeef9dcd1248 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   libglut,
   libx11,
-  libXt,
+  libxt,
   libxmu,
   libxi,
   libxext,
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     libGL
     libglut
     libx11
-    libXt
+    libxt
     libxmu
     libxi
     libxext
diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
index fb03ded01cd6..7de5ff821643 100644
--- a/pkgs/by-name/gp/gpsd/package.nix
+++ b/pkgs/by-name/gp/gpsd/package.nix
@@ -19,7 +19,7 @@
   guiSupport ? true,
   dbus-glib,
   libx11,
-  libXt,
+  libxt,
   libxpm,
   libxaw,
   libxext,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxaw
     libxext
     libxpm
-    libXt
+    libxt
     pango
   ];
 
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index d3eb3f74a956..5cffbb9c666b 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -8,7 +8,7 @@
   gawk,
   libx11,
   libxaw,
-  libXt,
+  libxt,
   libxmu, # for postscript and html output
   enableHtml ? false,
   psutils,
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     gawk
     libx11
     libxaw
-    libXt
+    libxt
     libxmu
   ]
   ++ lib.optionals enableHtml [
diff --git a/pkgs/by-name/ic/icon-lang/package.nix b/pkgs/by-name/ic/icon-lang/package.nix
index acd608c37110..97fb6773e4d9 100644
--- a/pkgs/by-name/ic/icon-lang/package.nix
+++ b/pkgs/by-name/ic/icon-lang/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXt,
+  libxt,
   withGraphics ? true,
 }:
 
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   buildInputs = lib.optionals withGraphics [
     libx11
-    libXt
+    libxt
   ];
 
   configurePhase =
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index 720a65957747..a7d0d803d7ca 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -6,7 +6,7 @@
   libxext,
   libxi,
   libxmu,
-  libXt,
+  libxt,
   libxtst,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libxmu
-    libXt
+    libxt
     libxtst
   ];
 
diff --git a/pkgs/by-name/je/jed/package.nix b/pkgs/by-name/je/jed/package.nix
index 68fb1a313283..91ee3fc4c605 100644
--- a/pkgs/by-name/je/jed/package.nix
+++ b/pkgs/by-name/je/jed/package.nix
@@ -6,7 +6,7 @@
   gpm,
   libxext,
   libxft,
-  libXt,
+  libxt,
   ncurses5,
   slang,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     gpm
     libxext
     libxft
-    libXt
+    libxt
     ncurses5
     slang
   ];
diff --git a/pkgs/by-name/ke/keyspersecond/package.nix b/pkgs/by-name/ke/keyspersecond/package.nix
index ee44ad513137..4651eea230af 100644
--- a/pkgs/by-name/ke/keyspersecond/package.nix
+++ b/pkgs/by-name/ke/keyspersecond/package.nix
@@ -12,7 +12,7 @@
   libxtst,
   libxkbcommon,
   libxcb,
-  libXt,
+  libxt,
   libxinerama,
 }:
 
@@ -27,7 +27,7 @@ let
     libxtst
     libxkbcommon
     libxcb
-    libXt
+    libxt
     libxinerama
   ];
 in
diff --git a/pkgs/by-name/li/links2/package.nix b/pkgs/by-name/li/links2/package.nix
index bbaa62fd4b79..dae295f20689 100644
--- a/pkgs/by-name/li/links2/package.nix
+++ b/pkgs/by-name/li/links2/package.nix
@@ -19,7 +19,7 @@
   directfb,
   enableX11 ? (!stdenv.hostPlatform.isDarwin),
   libx11,
-  libXt,
+  libxt,
   libxau, # GUI support
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableX11 [
     libx11
     libxau
-    libXt
+    libxt
   ]
   ++ lib.optionals enableDirectFB [ directfb ];
 
diff --git a/pkgs/by-name/li/listres/package.nix b/pkgs/by-name/li/listres/package.nix
index b473b29f671f..f4fb53abc6c6 100644
--- a/pkgs/by-name/li/listres/package.nix
+++ b/pkgs/by-name/li/listres/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Utility to list X resources for a widget written using a toolkit based on libXt";
+    description = "Utility to list X resources for a widget written using a toolkit based on libxt";
     homepage = "https://gitlab.freedesktop.org/xorg/app/listres";
     license = lib.licenses.x11;
     mainProgram = "listres";
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index bf5a23508ee2..e3b051b9faf2 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -11,7 +11,7 @@
   libxft,
   libxrender,
   libxmu,
-  libXt,
+  libxt,
   expat,
   libjpeg,
   libpng,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libxft
     libxrender
     libxmu
-    libXt
+    libxt
     expat
     libjpeg
     libpng
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 22f9dc95f14c..6a7ce182683d 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -24,7 +24,7 @@
   libx11,
   libxext,
   libxrender,
-  libXt,
+  libxt,
   libxtst,
   libgbm,
   pango,
@@ -76,7 +76,7 @@ let
       libx11
       libxext
       libxrender
-      libXt
+      libxt
       libxtst
       libgbm
       pango
diff --git a/pkgs/by-name/na/nas/package.nix b/pkgs/by-name/na/nas/package.nix
index 19648450a628..47f539375b6f 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -10,7 +10,7 @@
   libxaw,
   libxext,
   libxpm,
-  libXt,
+  libxt,
   xorg-cf-files,
   xorgproto,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxaw
     libxext
     libxpm
-    libXt
+    libxt
     xorgproto
   ];
 
diff --git a/pkgs/by-name/ne/nedit/package.nix b/pkgs/by-name/ne/nedit/package.nix
index a6bfb7174496..93f45ad00070 100644
--- a/pkgs/by-name/ne/nedit/package.nix
+++ b/pkgs/by-name/ne/nedit/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   motif,
   libxpm,
-  libXt,
+  libxt,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     motif
     libxpm
-    libXt
+    libxt
   ];
 
   # the linux config works fine on darwin too!
diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index f3f3a15aece9..4e723af9d831 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -10,7 +10,7 @@
   cmake,
   collada-dom,
   ffmpeg,
-  libXt,
+  libxt,
   lua,
   luajit,
   lz4,
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     collada-dom
     ffmpeg
-    libXt
+    libxt
     (if isAarch64Linux then lua else luajit)
     lz4
     mygui
diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
index bd4183cec054..5487b6ef17d7 100644
--- a/pkgs/by-name/op/opensc/package.nix
+++ b/pkgs/by-name/op/opensc/package.nix
@@ -10,7 +10,7 @@
   libiconv,
   pcsclite,
   libassuan,
-  libXt,
+  libxt,
   docbook_xsl,
   libxslt,
   docbook_xml_dtd_412,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     openssl
     libassuan
-    libXt
+    libxt
     libiconv
     docbook_xml_dtd_412
   ]
diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 059c5938036d..30e8b651e70b 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -11,7 +11,7 @@
 
   # buildInputs
   eigen,
-  libXt,
+  libxt,
   libpcap,
   libusb1,
   llvmPackages,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     eigen
-    libXt
+    libxt
     libpcap
     qt6.qtbase
     libusb1
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 0990e262630a..5187b3bfc81b 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -10,7 +10,7 @@
   wxGTK32,
   libxext,
   libxi,
-  libXt,
+  libxt,
   libxtst,
   xercesc,
   qrencode,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxext
     libxi
-    libXt
+    libxt
     libxtst
     libuuid
     libyubikey
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index cdd58157cd3a..58916d67cf6f 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -10,7 +10,7 @@
   libxi,
   libxpm,
   libxrandr,
-  libXt,
+  libxt,
   libxtst,
   perl,
   pkg-config,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxpm
     libxrandr
-    libXt
+    libxt
     libxtst
     perl
     readline
diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index f5121c582b85..62dcdff97d22 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -4,7 +4,7 @@
   lib,
   libxi,
   libxrandr,
-  libXt,
+  libxt,
   libxtst,
 }:
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   buildInputs = [
     libxi
     libxrandr
-    libXt
+    libxt
     libxtst
   ];
   tags = [ "portal,x11" ];
diff --git a/pkgs/by-name/rx/rxvt/package.nix b/pkgs/by-name/rx/rxvt/package.nix
index c4867528029c..409b3e4ffc45 100644
--- a/pkgs/by-name/rx/rxvt/package.nix
+++ b/pkgs/by-name/rx/rxvt/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libtool,
   libx11,
-  libXt,
+  libxt,
   libxpm,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libtool
     libx11
-    libXt
+    libxt
     libxpm
   ];
 
diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index 52d1738f753b..8e55947b9cbe 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -6,7 +6,7 @@
   ncurses,
   libx11,
   libxaw,
-  libXt,
+  libxt,
   libxext,
   libxmu,
   makeWrapper,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     libx11
     libxaw
-    libXt
+    libxt
     libxext
     libxmu
   ];
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 4c1f11005087..15e3e81caa29 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -10,7 +10,7 @@
   libxi,
   libice,
   libsm,
-  libXt,
+  libxt,
   libxmu,
   libGLU,
   libGL,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libice
     libsm
-    libXt
+    libxt
     libxmu
     libGLU
     libGL
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index 23f422d59172..b135c74d7d1e 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -7,7 +7,7 @@
   libxrandr,
   libxcursor,
   libxft,
-  libXt,
+  libxt,
   libxcb-util,
   libxcb-keysyms,
   libxcb-wm,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxcursor
     libxft
-    libXt
+    libxt
     libxcb-util
     libxcb-keysyms
     libxcb-wm
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 811ad6492efd..08ed40d90a08 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -14,7 +14,7 @@
   libsm,
   libice,
   libxi,
-  libXt,
+  libxt,
   libxrender,
   libXxf86vm,
   openscenegraph,
@@ -54,7 +54,7 @@ let
     libsm
     libice
     libxi
-    libXt
+    libxt
     libxrender
     libXxf86vm
     openscenegraph
@@ -143,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libice
     libxi
-    libXt
+    libxt
     libxrender
     libXxf86vm
     zlib
diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index 47ac51a1402c..7f7b1aa295c6 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -39,7 +39,7 @@
   libxft,
   libxinerama,
   libjpeg,
-  libXt,
+  libxt,
   libsm,
   freetype,
   fontconfig,
@@ -102,7 +102,7 @@ let
     ++ (lib.optional withPython python3)
     ++ (lib.optional withYaml libyaml)
     ++ (lib.optionals withGui' [
-      libXt
+      libxt
       libxext
       libxpm
       libxft
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 7b5eb792addb..1bd0c40c4688 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -24,7 +24,7 @@
   libx11,
   libxext,
   libxrender,
-  libXt,
+  libxt,
   libxtst,
   libgbm,
   pango,
@@ -81,7 +81,7 @@ let
       libx11
       libxext
       libxrender
-      libXt
+      libxt
       libxtst
       libgbm
       pango
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 314cfe566465..3f92c5b75827 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -11,7 +11,7 @@
   libxkbcommon,
   libxshmfence,
   libxfixes,
-  libXt,
+  libxt,
   libxi,
   libxcursor,
   libxscrnsaver,
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     stdenv.cc.libc
     zlib
     libx11
-    libXt
+    libxt
     libxext
     libsm
     libice
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 4c2c5e464c3a..423d9d54acd1 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -6,7 +6,7 @@
   xorgproto,
   imake,
   gccmakedep,
-  libXt,
+  libxt,
   libxmu,
   libxaw,
   libxext,
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     xorgproto
-    libXt
+    libxt
     libxmu
     libxaw
     libxext
diff --git a/pkgs/by-name/wi/wily/package.nix b/pkgs/by-name/wi/wily/package.nix
index c8ef9e68f5ef..fd23f70a641d 100644
--- a/pkgs/by-name/wi/wily/package.nix
+++ b/pkgs/by-name/wi/wily/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXt,
+  libxt,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXt
+    libxt
   ];
 
   patches = [ ./fix-gcc14-build.patch ];
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index c74f2fa6eb50..9ea5e52faa47 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -6,7 +6,7 @@
   m4,
   expat,
   libx11,
-  libXt,
+  libxt,
   libxaw,
   libxmu,
   bdftopcf,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     expat
     libx11
-    libXt
+    libxt
     libxaw
     libxmu
     bdftopcf
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index ce7cac6f48d5..7ea6a8480e92 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -9,7 +9,7 @@
   libxmu,
   libxpm,
   libxp,
-  libXt,
+  libxt,
   xorgproto,
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildInputs = [
     libxmu
-    libXt
+    libxt
     xorgproto
   ];
 
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index e09644d68291..5daee7f40e87 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -5,7 +5,7 @@
   ncurses,
   libjpeg,
   libx11,
-  libXt,
+  libxt,
   alsa-lib,
   aalib,
   libxft,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     libjpeg
     libx11
-    libXt
+    libxt
     libxft
     xorgproto
     libfs
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index 8f86637ca745..572c7bb0778c 100644
--- a/pkgs/by-name/xb/xbanish/package.nix
+++ b/pkgs/by-name/xb/xbanish/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxi,
-  libXt,
+  libxt,
   libxfixes,
   libxext,
 }:
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxi
-    libXt
+    libxt
     libxfixes
     libxext
   ];
diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index 43d4bed69ce0..bba06f21d954 100644
--- a/pkgs/by-name/xb/xbill/package.nix
+++ b/pkgs/by-name/xb/xbill/package.nix
@@ -8,7 +8,7 @@
   fetchurl,
   libx11,
   libxpm,
-  libXt,
+  libxt,
   motif,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxpm
-    libXt
+    libxt
     motif
   ];
 
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index e571be764d62..46a7a5660bb5 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   libx11,
   xorgproto,
-  libXt,
+  libxt,
   libxaw,
   libsm,
   libice,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     xorgproto
-    libXt
+    libxt
     libxaw
     libsm
     libice
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index a6c642dbf0eb..1bc52e5be5c0 100644
--- a/pkgs/by-name/xc/xconq/package.nix
+++ b/pkgs/by-name/xc/xconq/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxmu,
   libxaw,
-  libXt,
+  libxt,
   tcl,
   tk,
   libxext,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxmu
     libxaw
-    libXt
+    libxt
     tcl
     tk
     libxext
diff --git a/pkgs/by-name/xc/xcruiser/package.nix b/pkgs/by-name/xc/xcruiser/package.nix
index eae4c6fc4181..52b92812390e 100644
--- a/pkgs/by-name/xc/xcruiser/package.nix
+++ b/pkgs/by-name/xc/xcruiser/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   gccmakedep,
   imake,
-  libXt,
+  libxt,
   libxaw,
   libxpm,
   libxext,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
   buildInputs = [
-    libXt
+    libxt
     libxaw
     libxpm
     libxext
diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index 0ee43ef32dc0..4b2c81eef0ff 100644
--- a/pkgs/by-name/xe/xearth/package.nix
+++ b/pkgs/by-name/xe/xearth/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   imake,
   gccmakedep,
-  libXt,
+  libxt,
   libxext,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libXt
+    libxt
     libxext
   ];
 
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 500a394ba775..a311ad0681bc 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxaw,
   libxmu,
-  libXt,
+  libxt,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libx11
     libxaw
     libxmu
-    libXt
+    libxt
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/xl/xloadimage/package.nix b/pkgs/by-name/xl/xloadimage/package.nix
index 19db3f14138d..945275de5126 100644
--- a/pkgs/by-name/xl/xloadimage/package.nix
+++ b/pkgs/by-name/xl/xloadimage/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   fetchzip,
   libx11,
-  libXt,
+  libxt,
   autoreconfHook,
   quilt,
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXt
+    libxt
   ]
   ++ lib.optionals withJpegSupport [
     libjpeg
diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index 2bf2e3982b1a..7355d6253f33 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -7,7 +7,7 @@
   libxext,
   libxinerama,
   libxdmcp,
-  libXt,
+  libxt,
   autoreconfHook,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libxext.dev
     libxinerama
     libxdmcp
-    libXt
+    libxt
   ];
   nativeBuildInputs = [ autoreconfHook ];
 
diff --git a/pkgs/by-name/xo/xosd/package.nix b/pkgs/by-name/xo/xosd/package.nix
index 51ed8b34e53f..a1fb8c8e533e 100644
--- a/pkgs/by-name/xo/xosd/package.nix
+++ b/pkgs/by-name/xo/xosd/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXt,
+  libxt,
   xorgproto,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXt
+    libxt
     xorgproto
   ];
 
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index 92a2d103e90b..1713ce0c8580 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -17,7 +17,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXt,
+  libxt,
   libXxf86vm,
   libxml2,
   makeWrapper,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXt
+    libxt
     libXxf86vm
     libxml2
     pam
diff --git a/pkgs/by-name/xs/xsel/package.nix b/pkgs/by-name/xs/xsel/package.nix
index 876b4e975a2b..894aad3ebd78 100644
--- a/pkgs/by-name/xs/xsel/package.nix
+++ b/pkgs/by-name/xs/xsel/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   autoreconfHook,
   libx11,
-  libXt,
+  libxt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXt
+    libxt
   ];
 
   meta = {
diff --git a/pkgs/by-name/xs/xsok/package.nix b/pkgs/by-name/xs/xsok/package.nix
index 104e76c8b3a8..eb180a87dd68 100644
--- a/pkgs/by-name/xs/xsok/package.nix
+++ b/pkgs/by-name/xs/xsok/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   imake,
-  libXt,
+  libxt,
   libxaw,
   libxpm,
   libxext,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXt
+    libxt
     libxaw
     libxpm
     libxext
diff --git a/pkgs/by-name/xs/xsokoban/package.nix b/pkgs/by-name/xs/xsokoban/package.nix
index 834eb440ad2e..3bc9fad64975 100644
--- a/pkgs/by-name/xs/xsokoban/package.nix
+++ b/pkgs/by-name/xs/xsokoban/package.nix
@@ -5,7 +5,7 @@
   libx11,
   xorgproto,
   libxpm,
-  libXt,
+  libxt,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libxpm
-    libXt
+    libxt
   ];
 
   env.NIX_CFLAGS_COMPILE = "-I${libxpm.dev}/include/X11 -Wno-error=implicit-int -Wno-error=implicit-function-declaration";
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 48b887c6f5aa..9dbea754baa8 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  libXt,
+  libxt,
   libxaw,
   libxtst,
   libxi,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    libXt
+    libxt
     libxaw
     libxtst
     xorgproto
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
-    # avoid default libXt location
+    # avoid default libxt location
     "appdefaultdir=${placeholder "out"}/share/X11/app-defaults"
     "datarootdir=${placeholder "out"}/share"
   ];
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 3e37a145a37d..4946d87e0846 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -22,7 +22,7 @@
   libxpm,
   libxrender,
   libxres,
-  libXt,
+  libxt,
   libdrm,
   libtirpc,
   # Disable withLibunwind as LLVM's libunwind will conflict and does not support the right symbols.
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     libxpm
     libxrender
     libxres
-    libXt
+    libxt
     libdrm
     libtirpc
     libxcb
diff --git a/pkgs/by-name/xx/xxkb/package.nix b/pkgs/by-name/xx/xxkb/package.nix
index c9c1f6e03d32..b631cefec49b 100644
--- a/pkgs/by-name/xx/xxkb/package.nix
+++ b/pkgs/by-name/xx/xxkb/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXt,
+  libxt,
   libxext,
   libxpm,
   imake,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXt
+    libxt
     libxext
     libxpm
   ]
diff --git a/pkgs/by-name/xz/xzoom/package.nix b/pkgs/by-name/xz/xzoom/package.nix
index b6cdf3610d0b..3e722d3f7603 100644
--- a/pkgs/by-name/xz/xzoom/package.nix
+++ b/pkgs/by-name/xz/xzoom/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXt,
+  libxt,
   imake,
   gccmakedep,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXt
+    libxt
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/ya/yabasic/package.nix b/pkgs/by-name/ya/yabasic/package.nix
index a22e658da258..5be60c165135 100644
--- a/pkgs/by-name/ya/yabasic/package.nix
+++ b/pkgs/by-name/ya/yabasic/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libsm,
   libx11,
-  libXt,
+  libxt,
   libffi,
   ncurses,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libsm
     libx11
-    libXt
+    libxt
     libffi
     ncurses
   ];
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 5b9db65dfb72..bc5d1cd61122 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -14,7 +14,7 @@
   libxi,
   gmp,
   libxext,
-  libXt,
+  libxt,
   libxaw,
   libxmu,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libxi
     libxext
-    libXt
+    libxt
     libxaw
     libxmu
     zlib
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index c24e427b5894..a193c6360f58 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -34,7 +34,7 @@
   libxext,
   libxrender,
   libxtst,
-  libXt,
+  libxt,
   libxi,
   libxinerama,
   libxcursor,
@@ -281,7 +281,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxrender
     libxtst
-    libXt
+    libxt
     libxi
     libxinerama
     libxcursor
diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index 8eed8cf0d23d..31282db8d289 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -21,7 +21,7 @@
   libffcall,
   libx11,
   libxau,
-  libXt,
+  libxt,
   libxpm,
   libxext,
   xorgproto,
@@ -47,7 +47,7 @@ assert
   -> (
     libx11 != null
     && libxau != null
-    && libXt != null
+    && libxt != null
     && libxpm != null
     && xorgproto != null
     && libxext != null
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
   ++ lib.optionals x11Support [
     libx11
     libxau
-    libXt
+    libxt
     libxpm
     xorgproto
     libxext
diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index a72d4f4c4c80..d963a31ea02f 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -13,7 +13,7 @@
   curl,
   gcc,
   libsForQt5,
-  libXt,
+  libxt,
   qtbase,
   qttools,
   qtwebengine,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     libsndfile
     fftw
     curl
-    libXt
+    libxt
     qtbase
     qtwebsockets
     qtwayland
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 9c92cb1cab95..b82f46aadba6 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -26,7 +26,7 @@
   libxfixes,
   libxi,
   libxpm,
-  libXt,
+  libxt,
   libXxf86dga,
   libXxf86misc,
   libXxf86vm,
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxpm
-    libXt
+    libxt
     libXxf86dga
     libXxf86misc
     libXxf86vm
diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index 3df2e6873b3e..5ab0bfc0d909 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -7,7 +7,7 @@
   xorgproto,
   libx11,
   libxpm,
-  libXt,
+  libxt,
   libxcursor,
   alsa-lib,
   cmake,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libx11
     libxpm
-    libXt
+    libxt
     libxcursor
     alsa-lib
     zlib
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 0e4ebe0be5e7..de721a756fec 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -23,7 +23,7 @@
   libxmu,
   libxrandr,
   libxrender,
-  libXt,
+  libxt,
   libXxf86vm,
   xorgproto,
   # optional
@@ -91,7 +91,7 @@ let
         libxmu
         libxrandr
         libxrender
-        libXt
+        libxt
         libXxf86vm
         xorgproto
       ]
diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index 12783d3026b5..21db4a4f35bc 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -6,7 +6,7 @@
   cmake,
   setuptools,
   libx11,
-  libXt,
+  libxt,
   libGL,
   openimageio,
   imath,
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
-    libXt
+    libxt
     libGL
   ];
 
diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index dc0321db46d3..301ad84fa7d2 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -18,7 +18,7 @@
   lib,
   libGL,
   libx11,
-  libXt,
+  libxt,
   materialx,
   ninja,
   numpy,
@@ -129,7 +129,7 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXt
+    libxt
   ]
   ++ lib.optionals withOsl [ osl ]
   ++ lib.optionals withUsdView [ qt6.qtbase ]
diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index 96603815f3fb..1dec67697ee7 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -7,7 +7,7 @@
   makeWrapper,
   libcxx,
   libx11,
-  libXt,
+  libxt,
   libxdamage,
   glib,
   gtk3,
@@ -64,7 +64,7 @@ rec {
       gtk3
       libx11
       libxdamage
-      libXt
+      libxt
     ];
     installPhase = ''
       runHook preInstall
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 344f67f6b247..254a29aea333 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -18,7 +18,7 @@
   withCaca ? false,
   libcaca,
   libx11,
-  libXt,
+  libxt,
   libxpm,
   libxaw,
   aquaterm ? false,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals withX [
     libx11
     libxpm
-    libXt
+    libxt
     libxaw
   ]
   ++ lib.optionals withQt [
diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 9de6b54bbdfa..cea81636451e 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -6,7 +6,7 @@
   freetype,
   libx11,
   libxext,
-  libXt,
+  libxt,
   xorgproto,
   perl, # For building web manuals
   which,
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
         freetype # fontsrv uses these
         libx11
         libxext
-        libXt
+        libxt
         xorgproto
       ]
     else
@@ -70,7 +70,7 @@ stdenv.mkDerivation {
     CC9='$(command -v $CC)'
     CFLAGS='$NIX_CFLAGS_COMPILE'
     LDFLAGS='$(for f in $NIX_LDFLAGS; do echo "-Wl,$f"; done | xargs echo)'
-    ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "X11='${libXt.dev}/include'"}
+    ${lib.optionalString (!stdenv.hostPlatform.isDarwin) "X11='${libxt.dev}/include'"}
     EOF
 
     # make '9' available in the path so there's some way to find out $PLAN9
