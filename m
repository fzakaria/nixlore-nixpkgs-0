From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] treewide: rename all references to xorg.libXt to libxt
Date: Sat, 10 Jan 2026 21:52:41 +0000
Message-ID: <478832.patch.e736f576b012@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/e736f576b0126aec3c2d3a23369fa8e529f3ee97
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/graphics/ImageMagick/6.x.nix              | 4 ++--
 pkgs/applications/graphics/ImageMagick/default.nix          | 4 ++--
 pkgs/applications/networking/browsers/firefox/wrapper.nix   | 3 ++-
 pkgs/applications/networking/browsers/palemoon/bin.nix      | 4 ++--
 pkgs/applications/science/math/R/default.nix                | 6 +++---
 .../terminal-emulators/rxvt-unicode/default.nix             | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 .../applications/video/obs-studio/plugins/input-overlay.nix | 4 ++--
 .../virtualization/virtualbox/guest-additions/default.nix   | 6 +++---
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix           | 4 ++--
 pkgs/by-name/ac/activate-linux/package.nix                  | 4 ++--
 pkgs/by-name/al/alliance/package.nix                        | 4 ++--
 pkgs/by-name/an/anydesk/package.nix                         | 4 ++--
 pkgs/by-name/ba/baudline/package.nix                        | 4 ++--
 pkgs/by-name/ca/catclock/package.nix                        | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ce/cernlib/package.nix                         | 4 ++--
 pkgs/by-name/da/darcnes/package.nix                         | 4 ++--
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/dd/ddd/package.nix                             | 4 ++--
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix           | 4 ++--
 pkgs/by-name/dj/djview/package.nix                          | 4 ++--
 pkgs/by-name/dr/drawterm/package.nix                        | 4 ++--
 pkgs/by-name/e-/e-search/package.nix                        | 4 ++--
 pkgs/by-name/el/eli/package.nix                             | 4 ++--
 pkgs/by-name/em/emboss/package.nix                          | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/f3/f3d/package.nix                             | 4 ++--
 pkgs/by-name/fe/feh/package.nix                             | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/fv/fvwm2/package.nix                           | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/gh/ghostscript/package.nix                     | 4 ++--
 pkgs/by-name/gi/gifsicle/package.nix                        | 4 ++--
 pkgs/by-name/gl/gle/package.nix                             | 4 ++--
 pkgs/by-name/gp/gpsd/package.nix                            | 4 ++--
 pkgs/by-name/gr/groff/package.nix                           | 4 ++--
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/ic/icon-lang/package.nix                       | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                         | 4 ++--
 pkgs/by-name/je/jed/package.nix                             | 4 ++--
 pkgs/by-name/jo/jogl/package.nix                            | 3 ++-
 pkgs/by-name/ke/keyspersecond/package.nix                   | 4 ++--
 pkgs/by-name/la/lattice-diamond/package.nix                 | 4 ++--
 pkgs/by-name/li/libuiohook/package.nix                      | 4 ++--
 pkgs/by-name/li/links2/package.nix                          | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix                 | 4 ++--
 pkgs/by-name/na/nas/package.nix                             | 4 ++--
 pkgs/by-name/nc/ncview/package.nix                          | 4 ++--
 pkgs/by-name/ne/nedit/package.nix                           | 4 ++--
 pkgs/by-name/op/openmw/package.nix                          | 4 ++--
 pkgs/by-name/op/opensc/package.nix                          | 4 ++--
 pkgs/by-name/pc/pcl/package.nix                             | 4 ++--
 pkgs/by-name/pw/pwsafe/package.nix                          | 4 ++--
 pkgs/by-name/ra/ratpoison/package.nix                       | 4 ++--
 pkgs/by-name/re/remote-touchpad/package.nix                 | 4 ++--
 pkgs/by-name/rt/rtabmap/package.nix                         | 4 ++--
 pkgs/by-name/rx/rxvt/package.nix                            | 4 ++--
 pkgs/by-name/si/sil/package.nix                             | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sn/snake4/package.nix                          | 4 ++--
 pkgs/by-name/sn/snd/package.nix                             | 4 ++--
 pkgs/by-name/sp/spectrwm/package.nix                        | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/to/tor-browser/package.nix                     | 4 ++--
 pkgs/by-name/to/torcs/package.nix                           | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                      | 4 ++--
 pkgs/by-name/wi/wily/package.nix                            | 4 ++--
 pkgs/by-name/wt/wtk/package.nix                             | 4 ++--
 pkgs/by-name/x1/x11_ssh_askpass/package.nix                 | 4 ++--
 pkgs/by-name/x3/x3270/package.nix                           | 4 ++--
 pkgs/by-name/xa/Xaw3d/package.nix                           | 4 ++--
 pkgs/by-name/xa/xastir/package.nix                          | 4 ++--
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xbanish/package.nix                         | 4 ++--
 pkgs/by-name/xb/xbill/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xc/xcircuit/package.nix                        | 4 ++--
 pkgs/by-name/xc/xconq/package.nix                           | 4 ++--
 pkgs/by-name/xc/xcruiser/package.nix                        | 4 ++--
 pkgs/by-name/xe/xearth/package.nix                          | 4 ++--
 pkgs/by-name/xe/xedit/package.nix                           | 4 ++--
 pkgs/by-name/xe/xephem/package.nix                          | 4 ++--
 pkgs/by-name/xl/xloadimage/package.nix                      | 4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                       | 4 ++--
 pkgs/by-name/xl/xlogo/package.nix                           | 4 ++--
 pkgs/by-name/xo/xosd/package.nix                            | 4 ++--
 pkgs/by-name/xs/xscope/package.nix                          | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                    | 4 ++--
 pkgs/by-name/xs/xsel/package.nix                            | 4 ++--
 pkgs/by-name/xs/xsnow/package.nix                           | 4 ++--
 pkgs/by-name/xs/xsok/package.nix                            | 4 ++--
 pkgs/by-name/xs/xsokoban/package.nix                        | 4 ++--
 pkgs/by-name/xs/xspim/package.nix                           | 4 ++--
 pkgs/by-name/xt/xterm/package.nix                           | 4 ++--
 pkgs/by-name/xv/xv/package.nix                              | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix                           | 4 ++--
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
 pkgs/development/r-modules/default.nix                      | 2 +-
 pkgs/development/tools/replay-io/default.nix                | 4 ++--
 pkgs/games/speed-dreams/default.nix                         | 4 ++--
 pkgs/kde/gear/kmousetool/default.nix                        | 4 ++--
 pkgs/tools/graphics/gnuplot/default.nix                     | 4 ++--
 pkgs/tools/system/plan9port/default.nix                     | 6 +++---
 pkgs/top-level/perl-packages.nix                            | 2 +-
 124 files changed, 247 insertions(+), 244 deletions(-)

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
index 8c78c99263fe..72bbfc20909a 100644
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
 
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 449b19e005ab..4416ce71b05f 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -13,6 +13,7 @@
   ## various stuff that can be plugged in
   ffmpeg_7,
   xorg,
+  libxt,
   libxscrnsaver,
   libxext,
   libx11,
@@ -119,7 +120,7 @@ let
           xorg.libXxf86dga
           xorg.libXxf86vm
           libxext
-          xorg.libXt
+          libxt
           alsa-lib
           zlib
         ]
diff --git a/pkgs/applications/networking/browsers/palemoon/bin.nix b/pkgs/applications/networking/browsers/palemoon/bin.nix
index f9ab726d4e16..48e45dafc5d8 100644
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
index 78b35e4f00c7..c43a7917a88e 100644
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
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 09d82f1ea255..d9c108090eac 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -7,7 +7,7 @@
   ninja,
   obs-studio,
   qtbase,
-  xorg,
+  libxt,
   libxtst,
   libxi,
   libxinerama,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxtst
     libxext
     libxi
-    xorg.libXt
+    libxt
     libxinerama
     libxkbcommon
     libxkbfile
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 1d1cf9b4584d..de7823f7966a 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -5,7 +5,7 @@
   lib,
   dbus,
   kmod,
-  xorg,
+  libxt,
   libxrandr,
   libxmu,
   libxfixes,
@@ -65,7 +65,7 @@ let
     }
     {
       name = "libXt.so";
-      pkg = xorg.libXt;
+      pkg = libxt;
     }
   ];
 in
@@ -109,7 +109,7 @@ stdenv.mkDerivation {
             stdenv.cc.libc
             zlib
             libx11
-            xorg.libXt
+            libxt
             libxext
             libxmu
             libxfixes
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index f930dd98336b..3dfdad974bea 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -187,7 +187,7 @@ rec {
         at-spi2-atk
         libudev0-shim
 
-        xorg.libXt
+        libxt
         libxmu
         libxcb
         xorg.xcbutil
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index beb8a7af1795..26c40d2e0f6e 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -93,7 +93,7 @@ in
   nss_latest,
   onnxruntime,
   pango,
-  xorg,
+  libxt,
   libxtst,
   libxrender,
   libxi,
@@ -575,7 +575,7 @@ buildStdenv.mkDerivation {
       libxft
       libxi
       libxrender
-      xorg.libXt
+      libxt
       libxtst
       pixman
       xorgproto
diff --git a/pkgs/by-name/ac/activate-linux/package.nix b/pkgs/by-name/ac/activate-linux/package.nix
index 5ec299cf2f05..e67d3ccda23f 100644
--- a/pkgs/by-name/ac/activate-linux/package.nix
+++ b/pkgs/by-name/ac/activate-linux/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   lib,
   pkg-config,
-  xorg,
+  libxt,
   libxrandr,
   libxi,
   libxinerama,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    xorg.libXt
+    libxt
     xorgproto
     wayland
     wayland-protocols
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
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 426f9f6c6e5a..2cdf36d623b1 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -17,7 +17,7 @@
   libGLU,
   libGL,
   pango,
-  xorg,
+  libxt,
   libxtst,
   libxrender,
   libxrandr,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxmu
     libxrandr
     libxtst
-    xorg.libXt
+    libxt
     libice
     libsm
     libxrender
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
diff --git a/pkgs/by-name/ca/catclock/package.nix b/pkgs/by-name/ca/catclock/package.nix
index 7a4988f3afc3..e42e8bc6da01 100644
--- a/pkgs/by-name/ca/catclock/package.nix
+++ b/pkgs/by-name/ca/catclock/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   motif,
-  xorg,
+  libxt,
   libxext,
   libx11,
   withAudioTracking ? false,
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     motif
     libx11
     libxext
-    xorg.libXt
+    libxt
   ]
   ++ lib.optionals withAudioTracking [
     libpulseaudio
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 2aae204e6576..f6acf2ab30e4 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -7,7 +7,7 @@
   ksh,
   perl,
   libxinerama,
-  libXt,
+  libxt,
   libxext,
   libtirpc,
   motif,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxinerama
-    libXt
+    libxt
     libxext
     libtirpc
     motif
diff --git a/pkgs/by-name/ce/cernlib/package.nix b/pkgs/by-name/ce/cernlib/package.nix
index 75b02399e588..03dd6992b523 100644
--- a/pkgs/by-name/ce/cernlib/package.nix
+++ b/pkgs/by-name/ce/cernlib/package.nix
@@ -9,7 +9,7 @@
   openssl,
   libnsl,
   motif,
-  xorg,
+  libxt,
   libxft,
   libxaw,
   libx11,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libx11
     libxaw
     libxft
-    xorg.libXt
+    libxt
     libxcrypt
     motif
   ]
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
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 5fe58bce4678..737dab356dc2 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxt,
   libxtst,
   libxrender,
   libxrandr,
@@ -247,7 +248,7 @@ buildFHSEnv {
       libxinerama
       libxrandr
       libxrender
-      xorg.libXt
+      libxt
       libxtst
       xorg.libXxf86vm
       libxcb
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
diff --git a/pkgs/by-name/dj/djview/package.nix b/pkgs/by-name/dj/djview/package.nix
index 1945c82c063b..4ea51bc96674 100644
--- a/pkgs/by-name/dj/djview/package.nix
+++ b/pkgs/by-name/dj/djview/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   djvulibre,
   libsForQt5,
-  xorg,
+  libxt,
   libtiff,
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     djvulibre
     libsForQt5.qtbase
-    xorg.libXt
+    libxt
     libtiff
   ];
 
diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index cc6325a6d84c..e9b98a9a5a7e 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
   installShellFiles,
   makeWrapper,
-  xorg,
+  libxt,
   libx11,
   pkg-config,
   wayland-scanner,
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     ]
     ++ lib.optionals withXorg [
       libx11
-      xorg.libXt
+      libxt
     ];
 
   makeFlags =
diff --git a/pkgs/by-name/e-/e-search/package.nix b/pkgs/by-name/e-/e-search/package.nix
index a18a7baff43b..951cc856cb65 100644
--- a/pkgs/by-name/e-/e-search/package.nix
+++ b/pkgs/by-name/e-/e-search/package.nix
@@ -26,7 +26,7 @@
   libsForQt5,
   pango,
   pangomm,
-  xorg,
+  libxt,
   libxtst,
   libxrandr,
   libx11,
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     pangomm
     libx11
     libxrandr
-    xorg.libXt
+    libxt
     libxtst
     libxcb
     zlib
diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index 961f9b996f78..27907866d2e2 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   tk,
   ncurses,
-  xorg,
+  libxt,
   libxext,
   libxaw,
   libx11,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     ncurses
     fontconfig
     libx11.dev
-    xorg.libXt.dev
+    libxt.dev
     libxaw.dev
     libxext.dev
   ];
diff --git a/pkgs/by-name/em/emboss/package.nix b/pkgs/by-name/em/emboss/package.nix
index fba6c76e3b86..6c53c83c86c9 100644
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
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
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
index aee95ff8428c..3561a066f772 100644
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
diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
index 826d0e225a86..54fdfc74f589 100644
--- a/pkgs/by-name/fe/feh/package.nix
+++ b/pkgs/by-name/fe/feh/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
-  xorg,
+  libxt,
   libxinerama,
   libx11,
   imlib2Full,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [
-    xorg.libXt
+    libxt
     libx11
     libxinerama
     imlib2Full
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index c6a2892f4d11..b08e5d8b65e1 100644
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
index f11cdab163ac..27efc08d63c0 100644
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
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libxpm
     libice
     libsm
-    libXt
+    libxt
     libxau
     libxdmcp
   ];
diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 716500da94b0..17638604ffca 100644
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
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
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
diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index bb493f52f387..0a79f4f1874a 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -30,7 +30,7 @@
   libice,
   libx11,
   libxext,
-  xorg, # with CUPS, X11 only adds very little
+  libxt,
   dynamicDrivers ? true,
 
   # for passthru.tests
@@ -136,7 +136,7 @@ stdenv.mkDerivation rec {
     libice
     libx11
     libxext
-    xorg.libXt
+    libxt
   ]
   ++ lib.optional cupsSupport cups;
 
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
index c6252fe33a02..ad7be14303a4 100644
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
index 7199086f79a7..29d5f9c9d9ec 100644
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
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     libxaw
     libxext
     libxpm
-    libXt
+    libxt
     pango
   ];
 
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index c58aa80d54d2..385cd09ae622 100644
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
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 2f93428d93b6..862903fd65cd 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -46,7 +46,7 @@ buildFHSEnv {
       libsm
       libxmu
       libxi
-      xorg.libXt
+      libxt
       libxext
       libx11
       libxrender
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
index 061686d4f6b5..fcf5e02c8c23 100644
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
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     libxext
     libxi
     libxmu
-    libXt
+    libxt
     libxtst
   ];
 
diff --git a/pkgs/by-name/je/jed/package.nix b/pkgs/by-name/je/jed/package.nix
index 65570102f448..fe4d2eec3dcd 100644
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
diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index 9d5f6b653b23..d37893188c86 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -10,6 +10,7 @@
   xcbuild,
   udev,
   xorg,
+  libxt,
   libxrender,
   libxrandr,
   libxi,
@@ -86,7 +87,7 @@ stdenv.mkDerivation {
     libxrandr
     libxcursor
     libxi
-    xorg.libXt
+    libxt
     xorg.libXxf86vm
     libxrender
     libgbm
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
diff --git a/pkgs/by-name/la/lattice-diamond/package.nix b/pkgs/by-name/la/lattice-diamond/package.nix
index bdd6176526f4..cd312bcb928c 100644
--- a/pkgs/by-name/la/lattice-diamond/package.nix
+++ b/pkgs/by-name/la/lattice-diamond/package.nix
@@ -10,7 +10,7 @@
   zlib,
   freetype,
   fontconfig,
-  xorg,
+  libxt,
   libxrender,
   libxext,
   libx11,
@@ -133,7 +133,7 @@ stdenv.mkDerivation {
     libxrender
     libxext
     libx11
-    xorg.libXt
+    libxt
     libusb-compat-0_1
   ];
 
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index 08f0c1ce1550..afec35d7bc0f 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -9,7 +9,7 @@
   libxcb,
   libxkbcommon,
   xinput,
-  xorg,
+  libxt,
   libxtst,
   libxi,
   libxinerama,
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxi
     libxinerama
-    xorg.libXt
+    libxt
     libxtst
     libxext
     libxkbfile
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
 
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 7ca76a9b9a86..95d1dfaed676 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -46,7 +46,7 @@ let
       libxtst
       libxscrnsaver
       libice
-      xorg.libXt
+      libxt
     ];
   gstreamerDeps =
     pkgs: with pkgs.gst_all_1; [
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 56d47f549ea3..a0d66770850c 100644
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
index fddee4e73254..f5dc021cf6ba 100644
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
index f57bb2ef73d1..431a1a4f89d6 100644
--- a/pkgs/by-name/na/nas/package.nix
+++ b/pkgs/by-name/na/nas/package.nix
@@ -10,7 +10,7 @@
   libxaw,
   libxext,
   libxpm,
-  libXt,
+  libxt,
   xorgcffiles,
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
 
diff --git a/pkgs/by-name/nc/ncview/package.nix b/pkgs/by-name/nc/ncview/package.nix
index 6de44de0325f..5259aa000d99 100644
--- a/pkgs/by-name/nc/ncview/package.nix
+++ b/pkgs/by-name/nc/ncview/package.nix
@@ -6,7 +6,7 @@
   libpng,
   udunits,
   netcdf,
-  xorg,
+  libxt,
   libxaw,
   libx11,
   libsm,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxaw
-    xorg.libXt
+    libxt
   ];
 
   meta = {
diff --git a/pkgs/by-name/ne/nedit/package.nix b/pkgs/by-name/ne/nedit/package.nix
index 71f480878230..effa1558f00b 100644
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
index 1fe90a5082a3..5d0d953667bc 100644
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
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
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
index 6f92d963e21d..5473b56a5a87 100644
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
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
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
diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 4c205c33eb16..53eb9990375e 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -14,7 +14,7 @@
   opencv,
   pcl,
   liblapack,
-  xorg,
+  libxt,
   libsm,
   libice,
   libusb1,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     liblapack
     libsm
     libice
-    xorg.libXt
+    libxt
 
     ## Optional
     libusb1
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
index 8e3072f82697..ce53e41daeb6 100644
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
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     ncurses
     libx11
     libxaw
-    libXt
+    libxt
     libxext
     libxmu
   ];
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 15d0312762c9..28132b5fc15c 100644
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
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     libxi
     libice
     libsm
-    libXt
+    libxt
     libxmu
     libGLU
     libGL
diff --git a/pkgs/by-name/sn/snake4/package.nix b/pkgs/by-name/sn/snake4/package.nix
index 317e278ca641..53a8c232c93e 100644
--- a/pkgs/by-name/sn/snake4/package.nix
+++ b/pkgs/by-name/sn/snake4/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   shhmsg,
   shhopt,
-  xorg,
+  libxt,
   libxpm,
   libxext,
   libxaw,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     shhmsg
     shhopt
     libx11
-    xorg.libXt
+    libxt
     libxpm
     libxaw
     libxext
diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
index 8c7e2e69db62..140231f348dc 100644
--- a/pkgs/by-name/sn/snd/package.nix
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -7,7 +7,7 @@
   fftw,
   gsl,
   motif,
-  xorg,
+  libxt,
   libxpm,
   libxft,
   libxext,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     libxext
     libxft
     libxpm
-    xorg.libXt
+    libxt
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index c4186ceb3471..66e7a5393b85 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -7,7 +7,7 @@
   libxrandr,
   libxcursor,
   libxft,
-  libXt,
+  libxt,
   xcbutil,
   xcbutilkeysyms,
   xcbutilwm,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxcursor
     libxft
-    libXt
+    libxt
     xcbutil
     xcbutilkeysyms
     xcbutilwm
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
index 6df6696d94d2..1273d2cee14e 100644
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
diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index 6afc8c0aa67b..be9c865263f6 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -15,7 +15,7 @@
   libsm,
   libice,
   libxi,
-  libXt,
+  libxt,
   libxrender,
   libXxf86vm,
   libvorbis,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     libsm
     libice
     libxi
-    libXt
+    libxt
     libxrender
     libXxf86vm
     libpng
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 259907f6ac5e..2a0b974ca850 100644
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
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 26baa1587e4e..7970ca56c2c5 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -6,7 +6,7 @@
   dpkg,
   nss,
   nspr,
-  xorg,
+  libxt,
   libxtst,
   libxscrnsaver,
   libxrender,
@@ -89,7 +89,7 @@ let
     xcbutilkeysyms
     xcbutilrenderutil
     libx11
-    xorg.libXt
+    libxt
     libxext
     libsm
     libice
diff --git a/pkgs/by-name/wi/wily/package.nix b/pkgs/by-name/wi/wily/package.nix
index f5bcc3b7df6e..df440db5f14c 100644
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
diff --git a/pkgs/by-name/wt/wtk/package.nix b/pkgs/by-name/wt/wtk/package.nix
index bd217140b78f..4bf6b5fc370b 100644
--- a/pkgs/by-name/wt/wtk/package.nix
+++ b/pkgs/by-name/wt/wtk/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   requireFile,
   unzip,
-  xorg,
+  libxt,
   libxpm,
   libx11,
   libsm,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   libraries = [
     libxpm
-    xorg.libXt
+    libxt
     libx11
     libice
     libsm
diff --git a/pkgs/by-name/x1/x11_ssh_askpass/package.nix b/pkgs/by-name/x1/x11_ssh_askpass/package.nix
index 8523ac4798e8..758ee40a3b5b 100644
--- a/pkgs/by-name/x1/x11_ssh_askpass/package.nix
+++ b/pkgs/by-name/x1/x11_ssh_askpass/package.nix
@@ -5,7 +5,7 @@
   fetchDebianPatch,
   autoreconfHook,
   pkg-config,
-  xorg,
+  libxt,
   libx11,
   libsm,
   libice,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    xorg.libXt
+    libxt
     libice
     libsm
   ];
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 36efc0a5703e..1fce10c87c8d 100644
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
index 0b33f13034cf..7b74f001d12f 100644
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
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   ];
   propagatedBuildInputs = [
     libxmu
-    libXt
+    libxt
     xorgproto
   ];
 
diff --git a/pkgs/by-name/xa/xastir/package.nix b/pkgs/by-name/xa/xastir/package.nix
index d43f83dae8c3..4daf9abf5022 100644
--- a/pkgs/by-name/xa/xastir/package.nix
+++ b/pkgs/by-name/xa/xastir/package.nix
@@ -10,7 +10,7 @@
   gnused,
   libgeotiff,
   libtiff,
-  xorg,
+  libxt,
   libxpm,
   motif,
   pcre2,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libgeotiff
     libtiff
     libxpm
-    xorg.libXt
+    libxt
     motif
     pcre2
     perl
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 4cc18693f841..15b167f8d0a3 100644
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
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     ncurses
     libjpeg
     libx11
-    libXt
+    libxt
     libxft
     xorgproto
     libfs
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index 70fc54cff03c..032ce585515e 100644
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
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxi
-    libXt
+    libxt
     libxfixes
     libxext
   ];
diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index 72c440222be2..e11895a06f78 100644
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
index 280a66ed5257..c25c8444f7b0 100644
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
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     xorgproto
-    libXt
+    libxt
     libxaw
     libsm
     libice
diff --git a/pkgs/by-name/xc/xcircuit/package.nix b/pkgs/by-name/xc/xcircuit/package.nix
index e0c420acc377..eb919d73a5bd 100644
--- a/pkgs/by-name/xc/xcircuit/package.nix
+++ b/pkgs/by-name/xc/xcircuit/package.nix
@@ -10,7 +10,7 @@
   ngspice,
   tcl,
   tk,
-  xorg,
+  libxt,
   libxpm,
   libx11,
   libsm,
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     cairo
     ghostscript
     libsm
-    xorg.libXt
+    libxt
     libice
     libx11
     libxpm
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index 456ce4fc7a1b..05e5f811337a 100644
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
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     libx11
     libxmu
     libxaw
-    libXt
+    libxt
     tcl
     tk
     libxext
diff --git a/pkgs/by-name/xc/xcruiser/package.nix b/pkgs/by-name/xc/xcruiser/package.nix
index 639d0173fa11..8d4b0c665efb 100644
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
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     copyDesktopItems
   ];
   buildInputs = [
-    libXt
+    libxt
     libxaw
     libxpm
     libxext
diff --git a/pkgs/by-name/xe/xearth/package.nix b/pkgs/by-name/xe/xearth/package.nix
index c2abc89d1c87..c8b446be3bca 100644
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
index c2c4b976f24a..72455896280d 100644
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
diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
index d8867ed6fc2b..f57ce374bcce 100644
--- a/pkgs/by-name/xe/xephem/package.nix
+++ b/pkgs/by-name/xe/xephem/package.nix
@@ -9,7 +9,7 @@
   motif,
   openssl,
   groff,
-  xorg,
+  libxt,
   libxmu,
   libxext,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     openssl
     libxmu
     libxext
-    xorg.libXt
+    libxt
   ];
 
   patches = [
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
index ca892d5fdcda..0f117a9bc978 100644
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
 
diff --git a/pkgs/by-name/xl/xlogo/package.nix b/pkgs/by-name/xl/xlogo/package.nix
index 891d81a0c97b..1f44d2ca6e18 100644
--- a/pkgs/by-name/xl/xlogo/package.nix
+++ b/pkgs/by-name/xl/xlogo/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  xorg,
+  libxt,
   libxmu,
   libxext,
   libxaw,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libsm
     libxmu
     libxaw
-    xorg.libXt
+    libxt
   ];
 
   meta = {
diff --git a/pkgs/by-name/xo/xosd/package.nix b/pkgs/by-name/xo/xosd/package.nix
index 316a59f3f7d6..cbf3e04760b0 100644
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
 
diff --git a/pkgs/by-name/xs/xscope/package.nix b/pkgs/by-name/xs/xscope/package.nix
index 1a0d9d63a495..79ba960b0d41 100644
--- a/pkgs/by-name/xs/xscope/package.nix
+++ b/pkgs/by-name/xs/xscope/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   autoreconfHook,
   util-macros,
-  xorg,
+  libxt,
   xtrans,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    xorg.libXt
+    libxt
     xtrans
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
diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index 4f26f06c539c..6843638ed7ef 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -6,7 +6,7 @@
   libxml2,
   wrapGAppsHook3,
   gtk3-x11,
-  xorg,
+  libxt,
   libxtst,
   libxpm,
   libx11,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     gsl
     libx11
     libxpm
-    xorg.libXt
+    libxt
     libxtst
   ];
 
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
index 7909a38781e8..0e976b123449 100644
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
diff --git a/pkgs/by-name/xs/xspim/package.nix b/pkgs/by-name/xs/xspim/package.nix
index 7abb15471287..0e7229c38529 100644
--- a/pkgs/by-name/xs/xspim/package.nix
+++ b/pkgs/by-name/xs/xspim/package.nix
@@ -5,7 +5,7 @@
   imake,
   bison,
   flex,
-  xorg,
+  libxt,
   libxpm,
   libxmu,
   libxext,
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     libxext
     libxmu
     libxpm
-    xorg.libXt
+    libxt
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index ade40660d32d..6469a9415881 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  xorg,
+  libxt,
   libxft,
   libxext,
   libxaw,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libxaw
     xorgproto
-    xorg.libXt
+    libxt
     libxext
     libx11
     libsm
diff --git a/pkgs/by-name/xv/xv/package.nix b/pkgs/by-name/xv/xv/package.nix
index 5fee30c71840..3902d3f52657 100644
--- a/pkgs/by-name/xv/xv/package.nix
+++ b/pkgs/by-name/xv/xv/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  xorg,
+  libxt,
   libx11,
   libpng,
   libwebp,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libx11
-    xorg.libXt
+    libxt
     libpng
     libwebp
     libtiff
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 149e80c9412c..743ec16f83f5 100644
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
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    libXt
+    libxt
     libxaw
     libxtst
     xorgproto
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 4e270f151f21..3a8c857b912d 100644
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
index c0416341d5b0..1e8cc2b0d4c2 100644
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
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXt
+    libxt
     libxext
     libxpm
   ]
diff --git a/pkgs/by-name/xz/xzoom/package.nix b/pkgs/by-name/xz/xzoom/package.nix
index 418888b27fc8..0e45ddb52def 100644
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
index 4ef2631b8d7d..d8b110194e18 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -14,7 +14,7 @@
   curl,
   gcc,
   libsForQt5,
-  libXt,
+  libxt,
   qtbase,
   qttools,
   qtwebengine,
@@ -77,7 +77,7 @@ mkDerivation rec {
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
index e9a12301a2cc..4f0a4e7be4d0 100644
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
index b3f8f5a2bcde..46a89ec9a4e1 100644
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
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5a385cb88255..fab0008971d7 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -469,7 +469,7 @@ let
       libtiff
       libjpeg
       cairo.dev
-      xorg.libXt.dev
+      libxt.dev
       fontconfig.lib
     ];
     Cardinal = [ pkgs.which ];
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
diff --git a/pkgs/games/speed-dreams/default.nix b/pkgs/games/speed-dreams/default.nix
index 527d7d40bf35..b0b63464da79 100644
--- a/pkgs/games/speed-dreams/default.nix
+++ b/pkgs/games/speed-dreams/default.nix
@@ -15,7 +15,7 @@
   libsm,
   libice,
   libxi,
-  libXt,
+  libxt,
   libxrender,
   libXxf86vm,
   openscenegraph,
@@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
     libsm
     libice
     libxi
-    libXt
+    libxt
     libxrender
     libXxf86vm
     zlib
diff --git a/pkgs/kde/gear/kmousetool/default.nix b/pkgs/kde/gear/kmousetool/default.nix
index 7eca9ab12c73..3886aa8d9d74 100644
--- a/pkgs/kde/gear/kmousetool/default.nix
+++ b/pkgs/kde/gear/kmousetool/default.nix
@@ -1,14 +1,14 @@
 {
   mkKdeDerivation,
   qtmultimedia,
-  xorg,
+  libxt,
 }:
 mkKdeDerivation {
   pname = "kmousetool";
 
   extraBuildInputs = [
     qtmultimedia
-    xorg.libXt
+    libxt
   ];
   meta.mainProgram = "kmousetool";
 }
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index cd0f46f8da81..5168bf20f16c 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -18,7 +18,7 @@
   withCaca ? false,
   libcaca,
   libx11 ? null,
-  libXt ? null,
+  libxt ? null,
   libxpm ? null,
   libxaw ? null,
   aquaterm ? false,
@@ -68,7 +68,7 @@ in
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
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index bc9350e82d47..681d31a8dec8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38238,7 +38238,7 @@ with self;
     buildInputs = [
       pkgs.libx11
       pkgs.libxi
-      pkgs.xorg.libXt
+      pkgs.libxt
       pkgs.libxtst
     ];
     NIX_CFLAGS_LINK = "-lX11";
