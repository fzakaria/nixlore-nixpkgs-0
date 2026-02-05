From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] various: rename references from libXinerama to libxinerama
Date: Thu, 05 Feb 2026 21:16:07 +0000
Message-ID: <487427.patch.5e4a1bdd9cd2@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/5e4a1bdd9cd232e932eaae59f25cc9d7db903038
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/emulators/kega-fusion/default.nix         | 4 ++--
 pkgs/applications/emulators/mame/default.nix                | 4 ++--
 pkgs/applications/graphics/unigine-sanctuary/default.nix    | 4 ++--
 .../applications/graphics/unigine-superposition/default.nix | 6 +++---
 pkgs/applications/graphics/unigine-tropics/default.nix      | 4 ++--
 pkgs/applications/radio/fldigi/default.nix                  | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/mplayer/default.nix                 | 4 ++--
 pkgs/applications/video/mythtv/default.nix                  | 4 ++--
 pkgs/applications/video/simplescreenrecorder/default.nix    | 4 ++--
 pkgs/applications/virtualization/virtualbox/default.nix     | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix                 | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                     | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                          | 4 ++--
 pkgs/by-name/ad/adlplug/package.nix                         | 4 ++--
 pkgs/by-name/an/animeko/package.nix                         | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                       | 4 ++--
 pkgs/by-name/be/bepass/package.nix                          | 4 ++--
 pkgs/by-name/be/berry/package.nix                           | 4 ++--
 pkgs/by-name/be/bespokesynth/package.nix                    | 6 +++---
 pkgs/by-name/bg/bgs/package.nix                             | 4 ++--
 pkgs/by-name/bo/bonzomatic/package.nix                      | 4 ++--
 pkgs/by-name/bo/box2d/package.nix                           | 4 ++--
 pkgs/by-name/bo/box2d_2/package.nix                         | 4 ++--
 pkgs/by-name/bs/bspwm/package.nix                           | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-centaur/package.nix                    | 4 ++--
 pkgs/by-name/ch/chow-kick/package.nix                       | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix                 | 4 ++--
 pkgs/by-name/cl/clanlib/package.nix                         | 4 ++--
 pkgs/by-name/cl/clipqr/package.nix                          | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                       | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                         | 4 ++--
 pkgs/by-name/cw/cwm/package.nix                             | 4 ++--
 pkgs/by-name/da/daggerfall-unity/package.nix                | 4 ++--
 pkgs/by-name/da/darktile/package.nix                        | 4 ++--
 pkgs/by-name/de/delayarchitect/package.nix                  | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                        | 4 ++--
 pkgs/by-name/de/dexed/package.nix                           | 4 ++--
 pkgs/by-name/di/diopser/package.nix                         | 4 ++--
 pkgs/by-name/dm/dmenu-rs/package.nix                        | 4 ++--
 pkgs/by-name/dm/dmenu/package.nix                           | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix           | 4 ++--
 pkgs/by-name/du/dunst/package.nix                           | 4 ++--
 pkgs/by-name/dw/dwm/package.nix                             | 4 ++--
 pkgs/by-name/dz/dzen2/package.nix                           | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/ea/eaglemode/package.nix                       | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix                  | 4 ++--
 pkgs/by-name/en/ensemble-chorus/package.nix                 | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                        | 4 ++--
 pkgs/by-name/fi/filtr/package.nix                           | 4 ++--
 pkgs/by-name/fi/fire/package.nix                            | 4 ++--
 pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix    | 4 ++--
 pkgs/by-name/fl/fltk_1_3/package.nix                        | 4 ++--
 pkgs/by-name/fl/fltk_1_4/package.nix                        | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                         | 4 ++--
 pkgs/by-name/fo/focus/package.nix                           | 4 ++--
 pkgs/by-name/fo/foxotron/package.nix                        | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                         | 4 ++--
 pkgs/by-name/fv/fvwm2/package.nix                           | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                            | 4 ++--
 pkgs/by-name/ga/gate12/package.nix                          | 4 ++--
 pkgs/by-name/gc/gcs/package.nix                             | 4 ++--
 pkgs/by-name/gl/glfw3/package.nix                           | 4 ++--
 pkgs/by-name/gl/glslviewer/package.nix                      | 4 ++--
 pkgs/by-name/gt/gtk2/package.nix                            | 4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                       | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                    | 4 ++--
 pkgs/by-name/hs/hsetroot/package.nix                        | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/in/input-leap/package.nix                      | 4 ++--
 pkgs/by-name/ke/keyguard/package.nix                        | 4 ++--
 pkgs/by-name/ke/keynav/package.nix                          | 4 ++--
 pkgs/by-name/ke/keyspersecond/package.nix                   | 4 ++--
 pkgs/by-name/ki/kitty/package.nix                           | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                        | 4 ++--
 pkgs/by-name/le/leftwm/package.nix                          | 4 ++--
 pkgs/by-name/li/libagar/package.nix                         | 4 ++--
 pkgs/by-name/li/libfakeXinerama/package.nix                 | 4 ++--
 pkgs/by-name/li/librearp-lv2/package.nix                    | 4 ++--
 pkgs/by-name/li/librearp/package.nix                        | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix            | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                          | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                  | 4 ++--
 pkgs/by-name/me/methane/package.nix                         | 4 ++--
 pkgs/by-name/mi/midivisualizer/package.nix                  | 4 ++--
 pkgs/by-name/mu/mup/package.nix                             | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                        | 4 ++--
 pkgs/by-name/no/notion/package.nix                          | 4 ++--
 pkgs/by-name/od/odin2/package.nix                           | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                       | 4 ++--
 pkgs/by-name/oi/oilrush/package.nix                         | 6 +++---
 pkgs/by-name/op/open-vm-tools/package.nix                   | 4 ++--
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/op/openscenegraph/package.nix                  | 4 ++--
 pkgs/by-name/pe/pekwm/package.nix                           | 4 ++--
 pkgs/by-name/pi/pinentry-dmenu/package.nix                  | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                        | 4 ++--
 pkgs/by-name/pl/pluginval/package.nix                       | 4 ++--
 pkgs/by-name/pm/pmenu/package.nix                           | 4 ++--
 pkgs/by-name/pr/proteus/package.nix                         | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                          | 4 ++--
 pkgs/by-name/qu/quartz-wm/package.nix                       | 4 ++--
 pkgs/by-name/ra/radiance-vj/package.nix                     | 6 +++---
 pkgs/by-name/re/reevr/package.nix                           | 4 ++--
 pkgs/by-name/re/renoise/package.nix                         | 4 ++--
 pkgs/by-name/ri/ripplerx/package.nix                        | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/sb/sbs/package.nix                             | 4 ++--
 pkgs/by-name/sc/scrot/package.nix                           | 4 ++--
 pkgs/by-name/se/setroot/package.nix                         | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                          | 4 ++--
 pkgs/by-name/sh/show-midi/package.nix                       | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                       | 4 ++--
 pkgs/by-name/sn/snes9x/package.nix                          | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                   | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix                 | 4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix                | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                    | 4 ++--
 pkgs/by-name/so/sonobus/package.nix                         | 4 ++--
 pkgs/by-name/sp/spice-vdagent/package.nix                   | 4 ++--
 pkgs/by-name/sp/spice/package.nix                           | 4 ++--
 pkgs/by-name/sr/srandrd/package.nix                         | 4 ++--
 pkgs/by-name/st/stochas/package.nix                         | 4 ++--
 pkgs/by-name/su/surge-XT/package.nix                        | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                           | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/ti/time12/package.nix                          | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                           | 4 ++--
 pkgs/by-name/to/tonelib-gfx/package.nix                     | 4 ++--
 pkgs/by-name/to/tonelib-jam/package.nix                     | 4 ++--
 pkgs/by-name/to/tonelib-metal/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-noisereducer/package.nix            | 4 ++--
 pkgs/by-name/to/tonelib-zoom/package.nix                    | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                        | 4 ++--
 pkgs/by-name/tu/tunefish/package.nix                        | 4 ++--
 pkgs/by-name/uh/uhhyou-plugins-juce/package.nix             | 4 ++--
 pkgs/by-name/uh/uhhyou-plugins/package.nix                  | 4 ++--
 pkgs/by-name/un/unigine-heaven/package.nix                  | 4 ++--
 pkgs/by-name/un/unigine-valley/package.nix                  | 4 ++--
 pkgs/by-name/va/vaporizer2/package.nix                      | 4 ++--
 pkgs/by-name/vl/vlc/package.nix                             | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix                     | 4 ++--
 pkgs/by-name/wm/wmfs/package.nix                            | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                            | 4 ++--
 pkgs/by-name/wx/wxGTK31/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix                   | 4 ++--
 pkgs/by-name/xd/xdotool/package.nix                         | 4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix                | 4 ++--
 pkgs/by-name/xf/xfdashboard/package.nix                     | 4 ++--
 pkgs/by-name/xi/xine-lib/package.nix                        | 6 +++---
 pkgs/by-name/xi/xine-ui/package.nix                         | 4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                       | 4 ++--
 pkgs/by-name/xm/xmenu/package.nix                           | 4 ++--
 pkgs/by-name/xn/xnotify/package.nix                         | 4 ++--
 pkgs/by-name/xp/xprompt/package.nix                         | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                    | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                            | 4 ++--
 pkgs/by-name/ys/ysfx/package.nix                            | 4 ++--
 pkgs/by-name/zl/zlcompressor/package.nix                    | 4 ++--
 pkgs/by-name/zl/zlequalizer/package.nix                     | 4 ++--
 pkgs/by-name/zl/zlsplitter/package.nix                      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/libraries/libopenshot-audio/default.nix    | 4 ++--
 pkgs/development/ocaml-modules/raylib/default.nix           | 4 ++--
 pkgs/development/python-modules/screeninfo/default.nix      | 4 ++--
 pkgs/development/python-modules/wxpython/4.2.nix            | 4 ++--
 pkgs/development/tools/godot/3/default.nix                  | 4 ++--
 pkgs/development/tools/godot/common.nix                     | 4 ++--
 pkgs/os-specific/linux/conky/default.nix                    | 4 ++--
 .../os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix | 4 ++--
 181 files changed, 367 insertions(+), 367 deletions(-)

diff --git a/pkgs/applications/emulators/kega-fusion/default.nix b/pkgs/applications/emulators/kega-fusion/default.nix
index c6bf7ee2a0d5..fda1ee74cebd 100644
--- a/pkgs/applications/emulators/kega-fusion/default.nix
+++ b/pkgs/applications/emulators/kega-fusion/default.nix
@@ -13,7 +13,7 @@
   libx11,
   gdk-pixbuf,
   pango,
-  libXinerama,
+  libxinerama,
   mpg123,
   runtimeShell,
 }:
@@ -30,7 +30,7 @@ let
     libx11
     gdk-pixbuf
     pango
-    libXinerama
+    libxinerama
   ];
 
 in
diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index aad123a10c56..cfa8cf78e921 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -13,7 +13,7 @@
   glm,
   installShellFiles,
   libXi,
-  libXinerama,
+  libxinerama,
   libjpeg,
   libpcap,
   libpulseaudio,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libpulseaudio
-    libXinerama
+    libxinerama
     libXi
     fontconfig
   ]
diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
index c55dd35d8c7c..dac154938d79 100644
--- a/pkgs/applications/graphics/unigine-sanctuary/default.nix
+++ b/pkgs/applications/graphics/unigine-sanctuary/default.nix
@@ -7,7 +7,7 @@
   libx11,
   libxext,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libglvnd,
   openal,
   glibc,
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libXrandr
-    libXinerama
+    libxinerama
   ];
 
   dontUnpack = true;
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 06528e92d8cd..4d00389397b8 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -7,7 +7,7 @@
   fontconfig,
   zlib,
   qtquickcontrols2,
-  libXinerama,
+  libxinerama,
   libxcb,
   libsm,
   libXi,
@@ -52,7 +52,7 @@ let
       fontconfig
       zlib
       qtquickcontrols2
-      libXinerama
+      libxinerama
       libxcb
       libsm
       libXi
@@ -109,7 +109,7 @@ buildFHSEnv {
     fontconfig
     zlib
     qtquickcontrols2
-    libXinerama
+    libxinerama
     libxcb
     libsm
     libXi
diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
index d9438288c3d3..562f1161e64f 100644
--- a/pkgs/applications/graphics/unigine-tropics/default.nix
+++ b/pkgs/applications/graphics/unigine-tropics/default.nix
@@ -7,7 +7,7 @@
   libx11,
   libxext,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libglvnd,
   openal,
   glibc,
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libXrandr
-    libXinerama
+    libxinerama
   ];
 
   dontUnpack = true;
diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
index f15e934ded3c..b49fea2ef68d 100644
--- a/pkgs/applications/radio/fldigi/default.nix
+++ b/pkgs/applications/radio/fldigi/default.nix
@@ -10,7 +10,7 @@
   libsndfile,
   libsamplerate,
   libpulseaudio,
-  libXinerama,
+  libxinerama,
   gettext,
   pkg-config,
   alsa-lib,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    libXinerama
+    libxinerama
     gettext
     hamlib
     fltk_1_3
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 70ceea4088c6..57639826487d 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -97,7 +97,7 @@
   libXt,
   libXmu,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libxfixes,
@@ -356,7 +356,7 @@ stdenv.mkDerivation (
       libXmu
       libxext.dev
       libxdmcp
-      libXinerama
+      libxinerama
       libXrandr.dev
       libXtst
       libxfixes
diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index 68c978b8d912..bd9826976817 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -21,7 +21,7 @@
   libGLU,
   libGL,
   xineramaSupport ? true,
-  libXinerama,
+  libxinerama,
   xvSupport ? true,
   libXv,
   alsaSupport ? stdenv.hostPlatform.isLinux,
@@ -155,7 +155,7 @@ stdenv.mkDerivation {
   ++ lib.optional xvSupport libXv
   ++ lib.optional theoraSupport libtheora
   ++ lib.optional cacaSupport libcaca
-  ++ lib.optional xineramaSupport libXinerama
+  ++ lib.optional xineramaSupport libxinerama
   ++ lib.optional dvdnavSupport libdvdnav
   ++ lib.optional dvdreadSupport libdvdread
   ++ lib.optional bluraySupport libbluray
diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index 764226e7c822..06984df7a575 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -23,7 +23,7 @@
   libXv,
   libXrandr,
   libXvMC,
-  libXinerama,
+  libxinerama,
   libXxf86vm,
   libXmu,
   yasm,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libXvMC
     libXmu
-    libXinerama
+    libxinerama
     libXxf86vm
     libXmu
     libuuid
diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index dc812841c1bd..e58e8475fe22 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -7,7 +7,7 @@
   libjack2,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   qtx11extras,
   libxfixes,
   libGLU,
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libxfixes
-    libXinerama
+    libxinerama
     libGLU
     libGL
     libpulseaudio
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 0cc68f1bbb96..0143a199ee31 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -24,7 +24,7 @@
   glib,
   lvm2,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libopus,
   libtpms,
   qt6,
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qttools
     qtscxml
-    libXinerama
+    libxinerama
     SDL2
     libGLU
   ]
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index 40323285408e..1a40ebcf36fb 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXmu,
   libXpm,
   libjpeg,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXmu
     libXpm
     libjpeg
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 78e88184713b..6d4108851d8a 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libglvnd,
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     libxext
     libxfixes
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libglvnd
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index f6bd3ba94a7b..2257c25fb4ae 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libglvnd,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libglvnd
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index 9becde3bf4d3..c55ac1ef6f54 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -8,7 +8,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXxf86vm,
   go-licenses,
@@ -41,7 +41,7 @@ buildGoModule rec {
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXxf86vm
   ];
diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
index 195dad880243..4e43cdbe651d 100644
--- a/pkgs/by-name/ad/adlplug/package.nix
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -11,7 +11,7 @@
   freetype,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
 
@@ -97,7 +97,7 @@ stdenv.mkDerivation {
     freetype
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
   ]
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index fa6545657c7d..b81ad2ddb79d 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -7,7 +7,7 @@
   autoPatchelfHook,
   jetbrains, # Requird by upstream due to JCEF dependency
   fontconfig,
-  libXinerama,
+  libxinerama,
   libXrandr,
   file,
   gtk3,
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fontconfig
-    libXinerama
+    libxinerama
     libXrandr
     file
     shine
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index c09f93636af6..1b2aa4c60e2b 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXxf86vm,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libXrender,
   libxext,
   libtiff,
@@ -139,7 +139,7 @@ stdenv.mkDerivation rec {
     libx11
     libXxf86vm
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libXrender
     libXScrnSaver
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index 495df68dfc1a..34cdbc1aa151 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxcursor,
   libXrandr,
-  libXinerama,
+  libxinerama,
   xinput,
   libXi,
   libXxf86vm,
@@ -36,7 +36,7 @@ buildGoModule rec {
     libxft
     libxcursor
     libXrandr
-    libXinerama
+    libxinerama
     libXi
     xinput
     libXxf86vm
diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
index 8d82fb095f87..84eb367acb55 100644
--- a/pkgs/by-name/be/berry/package.nix
+++ b/pkgs/by-name/be/berry/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   makeDesktopItem,
   pkg-config,
   which,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     fontconfig
     freetype
   ];
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index 57af6305783d..56be533f2d86 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -15,7 +15,7 @@
   libusb1,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
   libXScrnSaver,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     # List obtained from https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
     libXScrnSaver
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.makeLibraryPath [
       libx11
       libXrandr
-      libXinerama
+      libxinerama
       libxext
       libxcursor
       libXScrnSaver
diff --git a/pkgs/by-name/bg/bgs/package.nix b/pkgs/by-name/bg/bgs/package.nix
index 2658955a0984..905576f50795 100644
--- a/pkgs/by-name/bg/bgs/package.nix
+++ b/pkgs/by-name/bg/bgs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXinerama,
+  libxinerama,
   imlib2,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
     imlib2
   ];
 
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index a6a705cf1f97..0407de609770 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   mesa_glu,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   xinput,
   libXi,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     mesa_glu
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     xinput
     libXi
diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 39ad5d5ed3aa..69c9ae68d4e9 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libxcursor,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libglut,
   xorgproto,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libglut
     xorgproto
diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
index b3f9d6ae9810..878be659a2b2 100644
--- a/pkgs/by-name/bo/box2d_2/package.nix
+++ b/pkgs/by-name/bo/box2d_2/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libglut,
   xorgproto,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libglut
     xorgproto
diff --git a/pkgs/by-name/bs/bspwm/package.nix b/pkgs/by-name/bs/bspwm/package.nix
index c5e621f5eba4..047de693024f 100644
--- a/pkgs/by-name/bs/bspwm/package.nix
+++ b/pkgs/by-name/bs/bspwm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libxcb,
-  libXinerama,
+  libxinerama,
   libxcb-util,
   libxcb-keysyms,
   libxcb-wm,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxcb
-    libXinerama
+    libxinerama
     libxcb-util
     libxcb-keysyms
     libxcb-wm
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 52dbfa485d9d..e8ffa5091629 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -6,7 +6,7 @@
   bison,
   mksh,
   perl,
-  libXinerama,
+  libxinerama,
   libXt,
   libxext,
   libtirpc,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
     libXt
     libxext
     libtirpc
diff --git a/pkgs/by-name/ch/chow-centaur/package.nix b/pkgs/by-name/ch/chow-centaur/package.nix
index 3d64018d3377..3ede88216279 100644
--- a/pkgs/by-name/ch/chow-centaur/package.nix
+++ b/pkgs/by-name/ch/chow-centaur/package.nix
@@ -10,7 +10,7 @@
   libxcb-keysyms,
   libxcb-util,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   alsa-lib,
   libjack2,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-keysyms
     libxcb-util
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/ch/chow-kick/package.nix b/pkgs/by-name/ch/chow-kick/package.nix
index 61665cf08624..9ef35ceb7d71 100644
--- a/pkgs/by-name/ch/chow-kick/package.nix
+++ b/pkgs/by-name/ch/chow-kick/package.nix
@@ -9,7 +9,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libjack2,
   libxkbcommon,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libjack2
     libxkbcommon
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index 9984c142abf0..0afc3e450f85 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -15,7 +15,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libdatrie,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     libdatrie
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index 80e63086325d..1fb2c5ba8a43 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libdatrie,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     libdatrie
diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index 5ecd5b46fec5..ff35737c75f7 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -11,7 +11,7 @@
   fontconfig,
   alsa-lib,
   libXrender,
-  libXinerama,
+  libxinerama,
   nix-update-script,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     alsa-lib
     libXrender
-    libXinerama
+    libxinerama
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index 1b8a8a0818bc..507e34c7377a 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -8,7 +8,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXxf86vm,
   makeDesktopItem,
@@ -41,7 +41,7 @@ buildGoModule rec {
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXxf86vm
     libgbm
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 34e7c22e772d..e7988c2e8932 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libxkbcommon,
   libXrandr,
   libXScrnSaver,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libxkbcommon
     libXrandr
     libXScrnSaver
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index 96caa2586f95..7bf553240226 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/cw/cwm/package.nix b/pkgs/by-name/cw/cwm/package.nix
index 57d658884acf..91afef136820 100644
--- a/pkgs/by-name/cw/cwm/package.nix
+++ b/pkgs/by-name/cw/cwm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libxft,
   bison,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
     libXrandr
     libxft
   ];
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index ece9ca3c8756..db7903e01906 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -9,7 +9,7 @@
   libXScrnSaver,
   libxcursor,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXxf86vm,
   libpulseaudio,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXScrnSaver
     libxcursor
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXxf86vm
     libpulseaudio
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index e86f15b2492d..cd2c650a398f 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libxcursor,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libXi,
   libxext,
   libXxf86vm,
@@ -33,7 +33,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libXrandr
-    libXinerama
+    libxinerama
     libXi
     libxext
     libXxf86vm
diff --git a/pkgs/by-name/de/delayarchitect/package.nix b/pkgs/by-name/de/delayarchitect/package.nix
index d13028d7d78c..1f90cdb3fcf4 100644
--- a/pkgs/by-name/de/delayarchitect/package.nix
+++ b/pkgs/by-name/de/delayarchitect/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libxext,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   freetype,
   alsa-lib,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     freetype
     alsa-lib
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index 7bb4183c0ff8..f58e1c76d674 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxkbfile,
   libXtst,
-  libXinerama,
+  libxinerama,
   libXi,
   libXrandr,
   libxkbcommon,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libportal
     libx11
     libxkbfile
-    libXinerama
+    libxinerama
     libXi
     libXrandr
     libXtst
diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
index 03e6a9167c11..3a7c4b631df0 100644
--- a/pkgs/by-name/de/dexed/package.nix
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
   freetype,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     freetype
     alsa-lib
diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
index ade8ae19d28a..85247edc0075 100644
--- a/pkgs/by-name/di/diopser/package.nix
+++ b/pkgs/by-name/di/diopser/package.nix
@@ -10,7 +10,7 @@
   freetype,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
 }:
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
     freetype
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
   ];
diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
index a01472a161ef..70ac55438b09 100644
--- a/pkgs/by-name/dm/dmenu-rs/package.nix
+++ b/pkgs/by-name/dm/dmenu-rs/package.nix
@@ -14,7 +14,7 @@
   expat,
   fontconfig,
   libxft,
-  libXinerama,
+  libxinerama,
   libxcb,
   aspell,
   xclip,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     fontconfig
     libxft
-    libXinerama
+    libxinerama
     libxcb
   ]
   ++ lib.optionals enablePlugins [
diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index 7e1de074d054..0ad19f9047ff 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   fontconfig,
   libx11,
-  libXinerama,
+  libxinerama,
   libxft,
   writeText,
   # customization
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libx11
-    libXinerama
+    libxinerama
     libxft
   ]
   ++ extraLibs;
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index c305f712deec..fd761c5c4b46 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -19,7 +19,7 @@
   libsm,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXxf86vm,
   libao,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXxf86vm
     libao
diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index d4a80f27537d..c59c8a10f0be 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -18,7 +18,7 @@
   libXScrnSaver,
   wayland,
   wayland-protocols,
-  libXinerama,
+  libxinerama,
   libnotify,
   pango,
   xorgproto,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withX11 [
     libx11
     libXScrnSaver
-    libXinerama
+    libxinerama
     xorgproto
     libXrandr
   ]
diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
index d2ae8dd87f7f..4956b3dd7896 100644
--- a/pkgs/by-name/dw/dwm/package.nix
+++ b/pkgs/by-name/dw/dwm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   libx11,
-  libXinerama,
+  libxinerama,
   libxft,
   writeText,
   pkg-config,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
     libxft
   ]
   ++ extraLibs;
diff --git a/pkgs/by-name/dz/dzen2/package.nix b/pkgs/by-name/dz/dzen2/package.nix
index 3f3fbfa4f429..24fe91d184b7 100644
--- a/pkgs/by-name/dz/dzen2/package.nix
+++ b/pkgs/by-name/dz/dzen2/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxft,
-  libXinerama,
+  libxinerama,
   libXpm,
 }:
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXinerama
+    libxinerama
     libXpm
   ];
 
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index d1ee580353b6..eb6e46ce7523 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libxfixes,
   libxft,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libpulseaudio,
   libsndfile,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxft
-    libXinerama
+    libxinerama
     libXrandr
     libpulseaudio
     libsndfile
diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index d614820614fa..2fae0af61801 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   perl,
   libx11,
-  libXinerama,
+  libxinerama,
   libjpeg,
   libpng,
   libtiff,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     perl
     libx11
-    libXinerama
+    libxinerama
     libjpeg
     libpng
     libtiff
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index f52f5dba09bf..16c96160224c 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -23,7 +23,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libxmp,
   libXrandr,
   libXScrnSaver,
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXScrnSaver
     libXxf86vm
diff --git a/pkgs/by-name/en/ensemble-chorus/package.nix b/pkgs/by-name/en/ensemble-chorus/package.nix
index 25fc6036e600..8eac7cd9414d 100644
--- a/pkgs/by-name/en/ensemble-chorus/package.nix
+++ b/pkgs/by-name/en/ensemble-chorus/package.nix
@@ -6,7 +6,7 @@
   alsa-lib,
   freetype,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   lv2,
   libjack2,
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
     alsa-lib
     freetype
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     lv2
     libjack2
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index a58dadc89ad6..018fb70d993f 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libpulseaudio,
   libxkbcommon,
@@ -248,7 +248,7 @@ let
         libxcursor
         libxext
         libXi
-        libXinerama
+        libxinerama
         libXrandr
         libpulseaudio
         libxkbcommon
diff --git a/pkgs/by-name/fi/filtr/package.nix b/pkgs/by-name/fi/filtr/package.nix
index d7584971a6e5..813dc8f577ff 100644
--- a/pkgs/by-name/fi/filtr/package.nix
+++ b/pkgs/by-name/fi/filtr/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   writableTmpDirAsHomeHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 585f8dd326d7..e1a5f6e3e2f7 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -11,7 +11,7 @@
   pkg-config,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
   freetype,
@@ -71,7 +71,7 @@ let
   x11Libs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
   ];
diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
index e607bc25ba0f..5bf8234c757a 100644
--- a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
+++ b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
@@ -21,7 +21,7 @@
   libGLU,
   libGL,
   libx11,
-  libXinerama,
+  libxinerama,
   libXrandr,
 }:
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
   buildInputs =
     lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libx11
-      libXinerama
+      libxinerama
       libXrandr
       libGLU
       libGL
diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
index 05243024ab10..8e536db065aa 100644
--- a/pkgs/by-name/fl/fltk_1_3/package.nix
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -11,7 +11,7 @@
   freetype,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libxfixes,
   libxcursor,
   libxft,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withXorg [
     libx11
     libxext
-    libXinerama
+    libxinerama
     libxfixes
     libxcursor
     libxft
diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
index 3d4bddb9d512..12d78c9d0324 100644
--- a/pkgs/by-name/fl/fltk_1_4/package.nix
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -11,7 +11,7 @@
   freetype,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libxfixes,
   libxcursor,
   libxft,
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withXorg [
     libx11
     libxext
-    libXinerama
+    libxinerama
     libxfixes
     libxcursor
     libxft
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 41f73f8ddeca..7a732d3fc098 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -11,7 +11,7 @@
   libXrandr,
   libXrender,
   xorgproto,
-  libXinerama,
+  libxinerama,
   imlib2,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libXrender
     xorgproto
-    libXinerama
+    libxinerama
     imlib2
   ];
 
diff --git a/pkgs/by-name/fo/focus/package.nix b/pkgs/by-name/fo/focus/package.nix
index 05b1bbcd13d3..10ffb2579d70 100644
--- a/pkgs/by-name/fo/focus/package.nix
+++ b/pkgs/by-name/fo/focus/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation {
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
   ];
 
   makeFlags = [ "PREFIX=\${out}" ];
diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index 6116699ef714..7d4ff8702b16 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -10,7 +10,7 @@
   zlib,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libXi,
   libxext,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     libXi
     libxext
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 44ae53aed972..0dcdee9dc482 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -25,7 +25,7 @@
   libxdmcp,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libXtst,
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 410a3b58f06f..580c4a62d8dc 100644
--- a/pkgs/by-name/fv/fvwm2/package.nix
+++ b/pkgs/by-name/fv/fvwm2/package.nix
@@ -9,7 +9,7 @@
   fribidi,
   libxcursor,
   libxft,
-  libXinerama,
+  libxinerama,
   libXpm,
   libXt,
   libpng,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     libxcursor
     libxft
-    libXinerama
+    libxinerama
     libXpm
     libXt
     libpng
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 407d9afa164d..26c87cd68843 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxft,
   libXi,
-  libXinerama,
+  libxinerama,
   libXpm,
   libXrandr,
   libXt,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxft
     libXi
-    libXinerama
+    libxinerama
     libXpm
     libXrandr
     libXt
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index 1f4bcee69954..77257bc426ae 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -6,7 +6,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXi,
   libXrandr,
   libXxf86vm,
@@ -34,7 +34,7 @@ buildGoModule rec {
     libGL
     libx11
     libxcursor
-    libXinerama
+    libxinerama
     libXi
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
index e9d07e87e394..f95cde61fd86 100644
--- a/pkgs/by-name/ga/gate12/package.nix
+++ b/pkgs/by-name/ga/gate12/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   writableTmpDirAsHomeHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index ef08eae5987a..541bd2da8b62 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libXi,
   libXxf86vm,
   mupdf,
@@ -45,7 +45,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libXrandr
-    libXinerama
+    libxinerama
     libXi
     libXxf86vm
     fontconfig
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index ec2737b17575..c6a28aeddf1d 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -7,7 +7,7 @@
   libGL,
   vulkan-loader,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libx11,
   libXi,
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libxkbcommon
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     libXi
     libxext
diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index e6b7ae61f257..a7bfc5bda895 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libXi,
   libxext,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     libXi
     libxext
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 9b6d0230f8b3..7d531176d3a9 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -16,7 +16,7 @@
   libxcursor,
   libxdamage,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   pango,
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXrender
   ]
-  ++ lib.optional xineramaSupport libXinerama
+  ++ lib.optional xineramaSupport libxinerama
   ++ lib.optional cupsSupport cups
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libxdamage
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 255b9b4cc415..83b85ef3b7d0 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXpm,
   libXrandr,
   libXrender,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXpm
     libXrandr
     libXrender
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 1505cd943689..0bb39e902402 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -7,7 +7,7 @@
   python3,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libxft,
   libXrender,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libxft
     libXrender
diff --git a/pkgs/by-name/hs/hsetroot/package.nix b/pkgs/by-name/hs/hsetroot/package.nix
index b83de557e1d6..b16fd3225385 100644
--- a/pkgs/by-name/hs/hsetroot/package.nix
+++ b/pkgs/by-name/hs/hsetroot/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   imlib2,
   libx11,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     imlib2
     libx11
-    libXinerama
+    libxinerama
   ];
 
   postPatch = lib.optionalString (!stdenv.cc.isGNU) ''
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 137f8ad59ff8..a76e2cf79c3f 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -13,7 +13,7 @@
   libXrender,
   fontconfig,
   libxft,
-  libXinerama,
+  libxinerama,
   libxcursor,
   cairo,
   libxfixes,
@@ -45,7 +45,7 @@ let
     libXrender
     fontconfig
     libxft
-    libXinerama
+    libxinerama
     stdenv.cc.cc
     libnotify
     glib
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 42316b9af5ef..c34d4ee2e665 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -23,7 +23,7 @@
   libxext,
   libxfixes,
   libxft,
-  libXinerama,
+  libxinerama,
   libXpm,
   libXrandr,
   libjpeg,
@@ -80,7 +80,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxft
-    libXinerama
+    libxinerama
     libXpm
     libXrandr
     libjpeg
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index 0d79e113edd8..a136722c976e 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libei,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXtst
-    libXinerama
+    libxinerama
     libXrandr
     libxdmcp
     libice
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index affd683a2b1a..0d6f19a2a6db 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -5,7 +5,7 @@
   gradle_9,
   jdk21,
   fontconfig,
-  libXinerama,
+  libxinerama,
   libXrandr,
   file,
   gtk3,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fontconfig
-    libXinerama
+    libxinerama
     libXrandr
     file
     gtk3
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index d4f3b027d61e..ece20451c09d 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -8,7 +8,7 @@
   libXtst,
   libXi,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   glib,
   cairo,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     libXtst
     libXi
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     glib
     cairo
diff --git a/pkgs/by-name/ke/keyspersecond/package.nix b/pkgs/by-name/ke/keyspersecond/package.nix
index 6ed792adc90d..9d96246df6d2 100644
--- a/pkgs/by-name/ke/keyspersecond/package.nix
+++ b/pkgs/by-name/ke/keyspersecond/package.nix
@@ -13,7 +13,7 @@
   libxkbcommon,
   libxcb,
   libXt,
-  libXinerama,
+  libxinerama,
 }:
 
 let
@@ -28,7 +28,7 @@ let
     libxkbcommon
     libxcb
     libXt
-    libXinerama
+    libxinerama
   ];
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 2f0d3d61226b..eb1152003c51 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -13,7 +13,7 @@
   libGL,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libxkbcommon,
   libXi,
@@ -89,7 +89,7 @@ buildPythonApplication rec {
     libcanberra
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     libxkbcommon
     libXi
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index 8b18829f1f88..cd8f98c6c616 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libXxf86vm,
@@ -31,7 +31,7 @@ let
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libXxf86vm
diff --git a/pkgs/by-name/le/leftwm/package.nix b/pkgs/by-name/le/leftwm/package.nix
index 667bef99c0c6..92e9fb6bd7c7 100644
--- a/pkgs/by-name/le/leftwm/package.nix
+++ b/pkgs/by-name/le/leftwm/package.nix
@@ -3,12 +3,12 @@
   fetchFromGitHub,
   rustPlatform,
   libx11,
-  libXinerama,
+  libxinerama,
 }:
 
 let
   rpathLibs = [
-    libXinerama
+    libxinerama
     libx11
   ];
 in
diff --git a/pkgs/by-name/li/libagar/package.nix b/pkgs/by-name/li/libagar/package.nix
index 990d06a0e75d..8d5fb0023923 100644
--- a/pkgs/by-name/li/libagar/package.nix
+++ b/pkgs/by-name/li/libagar/package.nix
@@ -10,7 +10,7 @@
   mandoc,
   libpng,
   libjpeg,
-  libXinerama,
+  libxinerama,
   freetype,
   SDL,
   libGL,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bsdbuild
     perl
-    libXinerama
+    libxinerama
     SDL
     libGL
     libmysqlclient
diff --git a/pkgs/by-name/li/libfakeXinerama/package.nix b/pkgs/by-name/li/libfakeXinerama/package.nix
index 64bdd70edcd7..2b74488e75c6 100644
--- a/pkgs/by-name/li/libfakeXinerama/package.nix
+++ b/pkgs/by-name/li/libfakeXinerama/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/li/librearp-lv2/package.nix b/pkgs/by-name/li/librearp-lv2/package.nix
index c3fa136bfd10..f4d61e08f9c3 100644
--- a/pkgs/by-name/li/librearp-lv2/package.nix
+++ b/pkgs/by-name/li/librearp-lv2/package.nix
@@ -10,7 +10,7 @@
   libxcb-keysyms,
   libxcb-util,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   alsa-lib,
   libjack2,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-keysyms
     libxcb-util
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/li/librearp/package.nix b/pkgs/by-name/li/librearp/package.nix
index 50473b911930..93578ebb5bd9 100644
--- a/pkgs/by-name/li/librearp/package.nix
+++ b/pkgs/by-name/li/librearp/package.nix
@@ -10,7 +10,7 @@
   libxcb-keysyms,
   libxcb-util,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   alsa-lib,
   libjack2,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-keysyms
     libxcb-util
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index b5e59d621c8d..7722ad7d788b 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -20,7 +20,7 @@
   libXrandr,
   libXi,
   libXScrnSaver,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libXpresent,
   libxdmcp,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libXi
     libXScrnSaver
-    libXinerama
+    libxinerama
     libxcursor
     libXpresent
     libxext
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 05ce5a522b13..7aa7554180b2 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -19,7 +19,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   zlib,
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     zlib
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 829ada2140fd..f7bdc8626a77 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   nix-update-script,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libglvnd
 
-    libXinerama
+    libxinerama
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index c326b69df65c..a4e5e4213a5a 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -19,7 +19,7 @@
   libmikmod,
   alsa-lib,
   nix-update-script,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     quesoglc
     clanlib
     libXrender
-    libXinerama
+    libxinerama
     libmikmod
     alsa-lib
   ];
diff --git a/pkgs/by-name/mi/midivisualizer/package.nix b/pkgs/by-name/mi/midivisualizer/package.nix
index 007a98bc76d5..198f2c084063 100644
--- a/pkgs/by-name/mi/midivisualizer/package.nix
+++ b/pkgs/by-name/mi/midivisualizer/package.nix
@@ -9,7 +9,7 @@
   glfw,
   makeWrapper,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   gtk3,
   ffmpeg-full,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     gtk3
   ];
diff --git a/pkgs/by-name/mu/mup/package.nix b/pkgs/by-name/mu/mup/package.nix
index 6942b8bff92a..6bc809661c39 100644
--- a/pkgs/by-name/mu/mup/package.nix
+++ b/pkgs/by-name/mu/mup/package.nix
@@ -9,7 +9,7 @@
   groff,
   netpbm,
   fltk,
-  libXinerama,
+  libxinerama,
   libXpm,
   libjpeg,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     fltk
-    libXinerama
+    libxinerama
     libXpm
     libjpeg
   ];
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index f6d7481f8355..b9cf86f1afde 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -30,7 +30,7 @@
   libxkbcommon,
   libxcb,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxau,
   libinput,
   libdrm,
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libxcb
     libXrandr
-    libXinerama
+    libxinerama
     libxau
 
     # for gdctl and gnome-service-client shebangs
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index dc5ce8f95ddf..4a6de245f9d5 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -32,7 +32,7 @@
   libxkbcommon,
   libxcb,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxau,
   libinput,
   libdrm,
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libxcb
     libXrandr
-    libXinerama
+    libxinerama
     libxau
 
     # for gdctl shebang
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 45f10edabb9d..11f0dc087941 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXrandr,
   lua,
   makeWrapper,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXrandr
     lua
     readline
diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index 1adbf2df30c9..bb0343002d48 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libGL,
   gcc-unwrapped,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libGL
   ];
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index 37de57f60459..c50b388fdfbb 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -16,7 +16,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libglvnd,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libglvnd
diff --git a/pkgs/by-name/oi/oilrush/package.nix b/pkgs/by-name/oi/oilrush/package.nix
index 5645bf662670..59678040a181 100644
--- a/pkgs/by-name/oi/oilrush/package.nix
+++ b/pkgs/by-name/oi/oilrush/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   fontconfig,
@@ -92,7 +92,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXinerama
+        libxinerama
         libXrandr
       ]
     }\
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXinerama
+        libxinerama
         libXrandr
       ]
     }\
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 63dfe9272dd5..8e2c15cd0515 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -18,7 +18,7 @@
   rpcsvc-proto,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libXi,
   libXrender,
   libXrandr,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtkmm3
     libx11
     libxext
-    libXinerama
+    libxinerama
     libXi
     libXrender
     libXrandr
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index d896a2fef9b0..d45ea21df23e 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   python3,
   libxml2,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libxau,
   libXrandr,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxml2
-    libXinerama
+    libxinerama
     libxcursor
     libxau
     libXrandr
diff --git a/pkgs/by-name/op/openscenegraph/package.nix b/pkgs/by-name/op/openscenegraph/package.nix
index 22ec061c8631..8a069ac83fd0 100644
--- a/pkgs/by-name/op/openscenegraph/package.nix
+++ b/pkgs/by-name/op/openscenegraph/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   doxygen,
   libx11,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libGLU,
   libGL,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libx11
-      libXinerama
+      libxinerama
       libXrandr
       libGLU
       libGL
diff --git a/pkgs/by-name/pe/pekwm/package.nix b/pkgs/by-name/pe/pekwm/package.nix
index 2ea55dc78608..797fff9ea9d9 100644
--- a/pkgs/by-name/pe/pekwm/package.nix
+++ b/pkgs/by-name/pe/pekwm/package.nix
@@ -7,7 +7,7 @@
   gnugrep,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXpm,
   libXrandr,
   libjpeg,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXpm
     libXrandr
     libjpeg
diff --git a/pkgs/by-name/pi/pinentry-dmenu/package.nix b/pkgs/by-name/pi/pinentry-dmenu/package.nix
index aa01657a173b..8d5648edbb18 100644
--- a/pkgs/by-name/pi/pinentry-dmenu/package.nix
+++ b/pkgs/by-name/pi/pinentry-dmenu/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   gpgme,
   libx11,
-  libXinerama,
+  libxinerama,
   libxft,
   pkg-config,
   zlib,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libconfig
     libgpg-error
     libx11
-    libXinerama
+    libxinerama
     libxft
   ];
 
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 9439c9c0f781..94e730476025 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrender,
   libXrandr,
   libxdmcp,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrender
     libXrandr
     libxdmcp
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index 3039319ec4c4..5de50832d61c 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   ladspaH,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     ladspaH
diff --git a/pkgs/by-name/pm/pmenu/package.nix b/pkgs/by-name/pm/pmenu/package.nix
index 9f25fd625d43..34cd6610f7db 100644
--- a/pkgs/by-name/pm/pmenu/package.nix
+++ b/pkgs/by-name/pm/pmenu/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXrender,
   conf ? null,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXrender
   ];
 
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index bd9a55b5f682..cf7e57ec80ba 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxext,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
   ];
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index 5655119ae780..b66e9cb4371d 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   writableTmpDirAsHomeHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index 0e3074604dcc..0be831151e78 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -6,7 +6,7 @@
   pixman,
   pkg-config,
   util-macros,
-  libXinerama,
+  libxinerama,
   libapplewm,
   xorgproto,
   libXrandr,
@@ -30,7 +30,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     util-macros
   ];
   buildInputs = [
-    libXinerama
+    libxinerama
     libapplewm
     xorgproto
     libXrandr
diff --git a/pkgs/by-name/ra/radiance-vj/package.nix b/pkgs/by-name/ra/radiance-vj/package.nix
index 5e3b0b4ac2c2..85b60c9e6024 100644
--- a/pkgs/by-name/ra/radiance-vj/package.nix
+++ b/pkgs/by-name/ra/radiance-vj/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libXi,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libXpresent,
   libxfixes,
   libxext,
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     libxcursor
     libXi
     libXrandr
-    libXinerama
+    libxinerama
     libXpresent
     libxfixes
     libxext
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage rec {
           libxcursor
           libXi
           libXrandr
-          libXinerama
+          libxinerama
           libXpresent
           libxfixes
           libxext
diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
index 522c71943328..ad7e82e3f496 100644
--- a/pkgs/by-name/re/reevr/package.nix
+++ b/pkgs/by-name/re/reevr/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   writableTmpDirAsHomeHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index fd58ed97bbe5..b97ac9fb3504 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   mpg123,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     pipewire
diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index 4b6fda9598ea..a28b247f9672 100644
--- a/pkgs/by-name/ri/ripplerx/package.nix
+++ b/pkgs/by-name/ri/ripplerx/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   nix-update-script,
   makeDesktopItem,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
   ];
 
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 6c9724a18e10..78ca24935564 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -25,7 +25,7 @@
   libXrandr,
   libxcursor,
   freetype,
-  libXinerama,
+  libxinerama,
   libxcb,
   zlib,
   pciutils,
@@ -53,7 +53,7 @@ let
     libXrandr
     libxcursor
     freetype
-    libXinerama
+    libxinerama
     libxcb
     zlib
     stdenv.cc.cc
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index 9f75c6fc2b0e..3d23e9b2a3bc 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -9,7 +9,7 @@
   libice,
   libsm,
   libxcrypt,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   librep,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libxcrypt
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     librep
diff --git a/pkgs/by-name/sb/sbs/package.nix b/pkgs/by-name/sb/sbs/package.nix
index 710c966b80c7..c4ff6ba1ab6b 100644
--- a/pkgs/by-name/sb/sbs/package.nix
+++ b/pkgs/by-name/sb/sbs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   imlib2,
-  libXinerama,
+  libxinerama,
   pkg-config,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     imlib2
     libx11
-    libXinerama
+    libxinerama
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index a329a9676fcf..3fc1fccb4a66 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libxfixes,
   libxcomposite,
-  libXinerama,
+  libxinerama,
   pkg-config,
   libbsd,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxcomposite
-    libXinerama
+    libxinerama
     libbsd
   ];
 
diff --git a/pkgs/by-name/se/setroot/package.nix b/pkgs/by-name/se/setroot/package.nix
index 5c9a4e4e7c12..211ae0e1a1a7 100644
--- a/pkgs/by-name/se/setroot/package.nix
+++ b/pkgs/by-name/se/setroot/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   fetchpatch,
   enableXinerama ? true,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     imlib2
   ]
-  ++ lib.optionals enableXinerama [ libXinerama ];
+  ++ lib.optionals enableXinerama [ libxinerama ];
 
   buildFlags = [ (if enableXinerama then "xinerama=1" else "xinerama=0") ];
 
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 3b8c6e889d50..de623dae0d29 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
index 2a1137527e85..332b0e95b1b9 100644
--- a/pkgs/by-name/sh/show-midi/package.nix
+++ b/pkgs/by-name/sh/show-midi/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
   makeDesktopItem,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
   ];
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 8c0c14ed05cc..3289c5924183 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -8,7 +8,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXinerama,
+  libxinerama,
   libjpeg,
   giflib,
   pkg-config,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxdamage
     libxext
-    libXinerama
+    libxinerama
     libjpeg
     giflib
   ];
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 816b07fecfc8..39919d9e92e5 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXv,
   libepoxy,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!withGtk) [
     libpng
     libxext
-    libXinerama
+    libxinerama
   ]
   ++ lib.optionals withGtk [
     gtkmm3
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index a2db5328dfca..65c9123764fd 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libxdmcp,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     libxdmcp
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index a60b561d9db0..37f0ad5fb9e9 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libxdmcp,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     libxdmcp
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index d2bee43cde2e..63ae1bc6c454 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libxdmcp,
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
     libx11
     libxcomposite
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     libxdmcp
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index e978ba193b4b..7e66f3c3d7a7 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libxdmcp,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
     libxdmcp
diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index 74a5ad00c7fa..d400fd6c0ec0 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libjack2,
   libopus,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
   ];
 
diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index 69c0eec48fe9..3d6b3ad97864 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -9,7 +9,7 @@
   libpciaccess,
   libxcb,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxfixes,
   dbus,
   libdrm,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libpciaccess
     libxcb
     libXrandr
-    libXinerama
+    libxinerama
     libxfixes
     dbus
     systemd
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 1e0b2dcdad43..b292927a9dd0 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -12,7 +12,7 @@
   libxfixes,
   libxext,
   libXrender,
-  libXinerama,
+  libxinerama,
   libjpeg,
   zlib,
   spice-protocol,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gst-plugins-base
     libxext
     libxfixes
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libcacard
diff --git a/pkgs/by-name/sr/srandrd/package.nix b/pkgs/by-name/sr/srandrd/package.nix
index 7998bc6216aa..2b2e99019017 100644
--- a/pkgs/by-name/sr/srandrd/package.nix
+++ b/pkgs/by-name/sr/srandrd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/st/stochas/package.nix b/pkgs/by-name/st/stochas/package.nix
index 9378f31c0337..42f69da6915f 100644
--- a/pkgs/by-name/st/stochas/package.nix
+++ b/pkgs/by-name/st/stochas/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
   freetype,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
     freetype
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index 0d1cb6ce5562..9ac6a722befb 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
 
   buildVST3 ? true,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
   ]
   ++ lib.optionals buildLV2 [ lv2 ];
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 0a1a8ab573aa..7292d9f97a88 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxft,
   libXi,
-  libXinerama,
+  libxinerama,
   libXtst,
   layout ? "mobile-intl",
   conf ? null,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxft
     libXi
-    libXinerama
+    libxinerama
     libXtst
   ];
 
diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index 72e02825e7c4..1adc31c271b1 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -37,7 +37,7 @@
   libXpm,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libjpeg,
   libXt,
   libsm,
@@ -106,7 +106,7 @@ let
       libxext
       libXpm
       libxft
-      libXinerama
+      libxinerama
       libjpeg
       libsm
       freetype
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index d26bbfec215e..6d2c02b7e279 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -20,7 +20,7 @@
   libXi,
   libXtst,
   libXrandr,
-  libXinerama,
+  libxinerama,
   xkeyboard-config,
   xinput,
   avahi-compat,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXi
     libXtst
     libXrandr
-    libXinerama
+    libxinerama
     libxkbfile
     xinput
     avahi-compat
diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
index 1bdcbac439ae..ed988fac94ce 100644
--- a/pkgs/by-name/ti/time12/package.nix
+++ b/pkgs/by-name/ti/time12/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   writableTmpDirAsHomeHook,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdmcp
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXtst
   ];
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 3cf1bd11b867..85951126ad59 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -11,7 +11,7 @@
   glib,
   imlib2,
   gtk3,
-  libXinerama,
+  libxinerama,
   libXrender,
   libxcomposite,
   libxdamage,
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     glib
     imlib2
     gtk3
-    libXinerama
+    libxinerama
     libXrender
     libxcomposite
     libxdamage
diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index a9a12ef8880b..092f6dfb609d 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -9,7 +9,7 @@
   libglvnd,
   curl,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libjack2,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     curl
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libjack2
diff --git a/pkgs/by-name/to/tonelib-jam/package.nix b/pkgs/by-name/to/tonelib-jam/package.nix
index b52974499e8b..1f27b987a481 100644
--- a/pkgs/by-name/to/tonelib-jam/package.nix
+++ b/pkgs/by-name/to/tonelib-jam/package.nix
@@ -9,7 +9,7 @@
   libglvnd,
   curl,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libjack2,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     curl
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libjack2
diff --git a/pkgs/by-name/to/tonelib-metal/package.nix b/pkgs/by-name/to/tonelib-metal/package.nix
index af8c203a5089..db32a8cb1c83 100644
--- a/pkgs/by-name/to/tonelib-metal/package.nix
+++ b/pkgs/by-name/to/tonelib-metal/package.nix
@@ -10,7 +10,7 @@
   libgbm,
   curl,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libjack2,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     curl
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libjack2
diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
index c7315655f7df..6eccf15248db 100644
--- a/pkgs/by-name/to/tonelib-noisereducer/package.nix
+++ b/pkgs/by-name/to/tonelib-noisereducer/package.nix
@@ -10,7 +10,7 @@
   libgbm,
   curl,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libjack2,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     curl
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libjack2
diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index 2397ce8ef529..c0902d5c21d6 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -9,7 +9,7 @@
   libglvnd,
   curl,
   libxcursor,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libjack2,
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     curl
     libxcursor
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libjack2
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 7475407e5d39..21ea8fb2fd4d 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libXxf86vm,
@@ -32,7 +32,7 @@ let
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libXxf86vm
diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
index 2bef50ba9a2a..af44d02c9e19 100644
--- a/pkgs/by-name/tu/tunefish/package.nix
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
   ];
 
diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
index 49c4c7e69789..fbf8c663f556 100644
--- a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libjack2,
   pkg-config,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libjack2
   ];
diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
index 350bcc33de83..bf4f6ceb10db 100644
--- a/pkgs/by-name/uh/uhhyou-plugins/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins/package.nix
@@ -15,7 +15,7 @@
   libxkbcommon,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   pango,
   gtkmm3,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     pango
     gtkmm3
diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 8517ae4af9c0..29d663b55ae9 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -9,7 +9,7 @@
   freetype,
   fontconfig,
   libXrender,
-  libXinerama,
+  libxinerama,
   autoPatchelfHook,
   libglvnd,
   openal,
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
     freetype
     fontconfig
     libXrender
-    libXinerama
+    libxinerama
   ];
 
   dontUnpack = true;
diff --git a/pkgs/by-name/un/unigine-valley/package.nix b/pkgs/by-name/un/unigine-valley/package.nix
index a0e483cea810..394164ec62f8 100644
--- a/pkgs/by-name/un/unigine-valley/package.nix
+++ b/pkgs/by-name/un/unigine-valley/package.nix
@@ -15,7 +15,7 @@
   freetype,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libglvnd,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     freetype
     libx11
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libglvnd
diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
index 708d1a84446e..f40dd736b09e 100644
--- a/pkgs/by-name/va/vaporizer2/package.nix
+++ b/pkgs/by-name/va/vaporizer2/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libjack2,
 }:
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libjack2
   ];
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 0e51e5b0b329..541873a0120f 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -23,7 +23,7 @@
   libGL,
   libsm,
   libxext,
-  libXinerama,
+  libxinerama,
   libXpm,
   libarchive,
   libass,
@@ -204,7 +204,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ optionals skins2Support [
     libxext
-    libXinerama
+    libxinerama
     libXpm
   ]
   ++ optionals waylandSupport [
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 45efa0f3df8f..887947fa2474 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -9,7 +9,7 @@
   wayland,
   withX ? true,
   libXi,
-  libXinerama,
+  libxinerama,
   libxft,
   libxfixes,
   libXtst,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withX [
       libXi
-      libXinerama
+      libxinerama
       libxft
       libxfixes
       libXtst
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 7fbd448a6433..664f4c7f17f1 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXmu,
   libXpm,
   libXrandr,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXmu
     libXpm
     libXrandr
diff --git a/pkgs/by-name/wm/wmfs/package.nix b/pkgs/by-name/wm/wmfs/package.nix
index 47af40e07f77..597dd4d82d7b 100644
--- a/pkgs/by-name/wm/wmfs/package.nix
+++ b/pkgs/by-name/wm/wmfs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   libx11,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXpm,
   libxft,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
   buildInputs = [
     imlib2
     libx11
-    libXinerama
+    libxinerama
     libXrandr
     libXpm
     libxft
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index 0c4d8a990c2a..4943314ec98e 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   libixp,
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     libixp
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index 9fd4bf665814..fb45867e40f7 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libGLU,
   libsm,
-  libXinerama,
+  libxinerama,
   libXtst,
   libXxf86vm,
   pkg-config,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     gtk3
     libsm
-    libXinerama
+    libxinerama
     libXtst
     libXxf86vm
     xorgproto
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index b7bf1124e034..13fb6c965cdb 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libGLU,
   libsm,
-  libXinerama,
+  libxinerama,
   libXtst,
   libXxf86vm,
   libnotify,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     gspell # wxTextCtrl spell checking
     gtk3
     libsm
-    libXinerama
+    libxinerama
     libXtst
     libXxf86vm
     libnotify # wxNotificationMessage backend
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 973fd1d4a91c..0845f39d3e09 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libGLU,
   libsm,
-  libXinerama,
+  libxinerama,
   libXtst,
   libXxf86vm,
   libnotify,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     gspell # wxTextCtrl spell checking
     gtk3
     libsm
-    libXinerama
+    libxinerama
     libXtst
     libXxf86vm
     libnotify # wxNotificationMessage backend
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index b06b53ebe57a..99b000d2909b 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -8,7 +8,7 @@
   libXtst,
   xorgproto,
   libXi,
-  libXinerama,
+  libxinerama,
   libxkbcommon,
   libxext,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
     xorgproto
     libXi
-    libXinerama
+    libxinerama
     libxkbcommon
     libxext
   ];
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index e31acaaa2aa8..19e6c34111f0 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   ncurses,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     ncurses
diff --git a/pkgs/by-name/xf/xfdashboard/package.nix b/pkgs/by-name/xf/xfdashboard/package.nix
index 333c4851cbc4..0529e2325824 100644
--- a/pkgs/by-name/xf/xfdashboard/package.nix
+++ b/pkgs/by-name/xf/xfdashboard/package.nix
@@ -10,7 +10,7 @@
   clutter,
   gettext,
   libxcomposite,
-  libXinerama,
+  libxinerama,
   libxdamage,
   libx11,
   libwnck,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxdamage
-    libXinerama
+    libxinerama
     libwnck
     libxfce4ui
     libxfce4util
diff --git a/pkgs/by-name/xi/xine-lib/package.nix b/pkgs/by-name/xi/xine-lib/package.nix
index 1255e7bc33ce..96a26814b0fe 100644
--- a/pkgs/by-name/xi/xine-lib/package.nix
+++ b/pkgs/by-name/xi/xine-lib/package.nix
@@ -10,7 +10,7 @@
   libGLU,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libXv,
   libcaca,
   libcdio,
@@ -63,8 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxext
-    libXinerama
-    libXinerama
+    libxinerama
+    libxinerama
     libXv
     libXv
     libcaca
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index 336f4be191c3..bd214133fb3a 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -6,7 +6,7 @@
   libxext,
   libxft,
   libXi,
-  libXinerama,
+  libxinerama,
   libXtst,
   libXv,
   libXxf86vm,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libXi
-    libXinerama
+    libxinerama
     libXtst
     libXv
     libXxf86vm
diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index 0c2d9b8d275b..2bf2e3982b1a 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -5,7 +5,7 @@
   pam ? null,
   libx11,
   libxext,
-  libXinerama,
+  libxinerama,
   libxdmcp,
   libXt,
   autoreconfHook,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     pam
     libx11
     libxext.dev
-    libXinerama
+    libxinerama
     libxdmcp
     libXt
   ];
diff --git a/pkgs/by-name/xm/xmenu/package.nix b/pkgs/by-name/xm/xmenu/package.nix
index 44dabec34149..6763e8bc0dc3 100644
--- a/pkgs/by-name/xm/xmenu/package.nix
+++ b/pkgs/by-name/xm/xmenu/package.nix
@@ -5,7 +5,7 @@
   imlib2,
   libx11,
   libxft,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxft
-    libXinerama
+    libxinerama
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xn/xnotify/package.nix b/pkgs/by-name/xn/xnotify/package.nix
index eab1b3993111..8fb402124502 100644
--- a/pkgs/by-name/xn/xnotify/package.nix
+++ b/pkgs/by-name/xn/xnotify/package.nix
@@ -7,7 +7,7 @@
   imlib2,
   libx11,
   libxft,
-  libXinerama,
+  libxinerama,
   conf ? null,
 }:
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxft
-    libXinerama
+    libxinerama
   ];
 
   postPatch =
diff --git a/pkgs/by-name/xp/xprompt/package.nix b/pkgs/by-name/xp/xprompt/package.nix
index ec0646a6bfd0..d000e8af03d1 100644
--- a/pkgs/by-name/xp/xprompt/package.nix
+++ b/pkgs/by-name/xp/xprompt/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   libx11,
   libxft,
-  libXinerama,
+  libxinerama,
   conf ? null,
   nix-update-script,
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libx11
     libxft
-    libXinerama
+    libxinerama
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index 87547c2d327c..ad905b5405c8 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -15,7 +15,7 @@
   libxext,
   libxft,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXt,
   libXxf86vm,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXt
     libXxf86vm
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 49b18c572c38..8f6f3626258d 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxext,
   libXi,
-  libXinerama,
+  libxinerama,
   libxkbcommon,
   libXrandr,
   libXScrnSaver,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libXi
-    libXinerama
+    libxinerama
     libxkbcommon
     libXrandr
     libXScrnSaver
diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index 1657f25a4d1f..b661cfe2c22c 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libglvnd,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libglvnd
   ];
diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 069a355bd5a3..56e12311ab6c 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -19,7 +19,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libepoxy,
   libjack2,
@@ -59,7 +59,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libepoxy
     libjack2
diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
index 9ed9e8f5735b..9f0d3c41a8a0 100644
--- a/pkgs/by-name/zl/zlequalizer/package.nix
+++ b/pkgs/by-name/zl/zlequalizer/package.nix
@@ -19,7 +19,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libepoxy,
   libjack2,
@@ -59,7 +59,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libepoxy
     libjack2
diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index 85a151ef8fe1..e7b234b4527d 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -19,7 +19,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libepoxy,
   libjack2,
@@ -59,7 +59,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libepoxy
     libjack2
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 0cc64b844827..3298d1d947e0 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -36,7 +36,7 @@
   libXtst,
   libXt,
   libXi,
-  libXinerama,
+  libxinerama,
   libxcursor,
   libXrandr,
   fontconfig,
@@ -283,7 +283,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
     libXt
     libXi
-    libXinerama
+    libxinerama
     libxcursor
     libXrandr
     fontconfig
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 8e85a68c963c..2cb443f97154 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXrandr,
   pkg-config,
   zlib,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxcursor
           libxext
           libxft
-          libXinerama
+          libxinerama
           libXrandr
         ]
     );
diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index 7119a660328b..fdef8003c22b 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
 }:
 
@@ -48,7 +48,7 @@ buildDunePackage rec {
     libx11
     libxcursor
     libXi
-    libXinerama
+    libxinerama
     libXrandr
   ];
 
diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
index 78313d528de2..63db43c93cda 100644
--- a/pkgs/development/python-modules/screeninfo/default.nix
+++ b/pkgs/development/python-modules/screeninfo/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   libx11,
-  libXinerama,
+  libxinerama,
   libXrandr,
   poetry-core,
   pyobjc-framework-Cocoa,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   postPatch = lib.optionalString (stdenv.isLinux) ''
     substituteInPlace screeninfo/enumerators/xinerama.py \
       --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libx11}/lib/libX11.so")' \
-      --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libXinerama}/lib/libXinerama.so")'
+      --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libxinerama}/lib/libXinerama.so")'
     substituteInPlace screeninfo/enumerators/xrandr.py \
       --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libx11}/lib/libX11.so")' \
       --replace 'load_library("Xrandr")' 'ctypes.cdll.LoadLibrary("${libXrandr}/lib/libXrandr.so")'
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 8802cb45a94b..c8f0cfe65792 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -26,7 +26,7 @@
   libGL,
   libGLU,
   libsm,
-  libXinerama,
+  libxinerama,
   libXtst,
   libXxf86vm,
   libglvnd,
@@ -103,7 +103,7 @@ buildPythonPackage rec {
     libGL
     libGLU
     libsm
-    libXinerama
+    libxinerama
     libXtst
     libXxf86vm
     libglvnd
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index cedefa6c2d15..e964051a4ca3 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -14,7 +14,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXrender,
   makeWrapper,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (self: {
     libxext
     libxfixes
     libXi
-    libXinerama
+    libxinerama
     libXrandr
     libXrender
     openssl
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 39c4332cac94..a1d63f2602b6 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -34,7 +34,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libxkbcommon,
   libXrandr,
   libXrender,
@@ -592,7 +592,7 @@ let
             libxext
             libxfixes
             libXi
-            libXinerama
+            libxinerama
             libXrandr
             libXrender
           ]
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 4bbd077de57c..c792d6e51724 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -10,7 +10,7 @@
   # dependencies
   glib,
   libxfixes,
-  libXinerama,
+  libxinerama,
   catch2,
   gperf,
 
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    libXinerama
+    libxinerama
   ]
   ++ lib.optional ncursesSupport ncurses
   ++ lib.optionals x11Support [
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
index 665147c1c615..352e23fc6adf 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -13,7 +13,7 @@
   libXtst,
   libXi,
   libXrandr,
-  libXinerama,
+  libxinerama,
 }:
 
 let
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libXtst
     libXi
     libXrandr
-    libXinerama
+    libxinerama
     glibc
     libGL
     (lib.getLib stdenv.cc.cc)
