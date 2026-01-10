From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] treewide: rename all references to xorg.libXinerama to libxinerama
Date: Sat, 10 Jan 2026 21:52:30 +0000
Message-ID: <478832.patch.ef6a842ccc56@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/ef6a842ccc56c22d2eab74c825aad8653f33300a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/emulators/kega-fusion/default.nix         | 4 ++--
 pkgs/applications/emulators/libretro/cores/dolphin.nix      | 3 ++-
 pkgs/applications/emulators/mame/default.nix                | 4 ++--
 pkgs/applications/emulators/wine/base.nix                   | 2 +-
 pkgs/applications/graphics/imlibsetroot/default.nix         | 4 ++--
 pkgs/applications/graphics/unigine-sanctuary/default.nix    | 4 ++--
 .../applications/graphics/unigine-superposition/default.nix | 6 +++---
 pkgs/applications/graphics/unigine-tropics/default.nix      | 4 ++--
 pkgs/applications/misc/input-leap/default.nix               | 4 ++--
 pkgs/applications/misc/organicmaps/default.nix              | 3 ++-
 pkgs/applications/networking/netmaker/default.nix           | 3 ++-
 .../networking/remote/citrix-workspace/generic.nix          | 3 ++-
 pkgs/applications/office/libreoffice/default.nix            | 3 ++-
 pkgs/applications/radio/fldigi/default.nix                  | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/mplayer/default.nix                 | 4 ++--
 pkgs/applications/video/mythtv/default.nix                  | 4 ++--
 .../applications/video/obs-studio/plugins/input-overlay.nix | 3 ++-
 pkgs/applications/video/simplescreenrecorder/default.nix    | 4 ++--
 pkgs/applications/virtualization/virtualbox/default.nix     | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/by-name/_4/_4d-minesweeper/package.nix                 | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                     | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                          | 4 ++--
 pkgs/by-name/ac/activate-linux/package.nix                  | 3 ++-
 pkgs/by-name/ad/adlplug/package.nix                         | 4 ++--
 pkgs/by-name/ai/airwin2rack/package.nix                     | 3 ++-
 pkgs/by-name/an/animeko/package.nix                         | 4 ++--
 pkgs/by-name/ar/ardour/package.nix                          | 3 ++-
 pkgs/by-name/ar/argyllcms/package.nix                       | 4 ++--
 pkgs/by-name/as/astromenace/package.nix                     | 4 ++--
 pkgs/by-name/be/bemenu/package.nix                          | 4 ++--
 pkgs/by-name/be/bepass/package.nix                          | 4 ++--
 pkgs/by-name/be/berry/package.nix                           | 4 ++--
 pkgs/by-name/be/bespokesynth/package.nix                    | 6 +++---
 pkgs/by-name/bg/bgs/package.nix                             | 4 ++--
 pkgs/by-name/bo/bonzomatic/package.nix                      | 4 ++--
 pkgs/by-name/bo/bottles/package.nix                         | 2 +-
 pkgs/by-name/bo/box2d/package.nix                           | 4 ++--
 pkgs/by-name/bo/box2d_2/package.nix                         | 4 ++--
 pkgs/by-name/bs/bspwm/package.nix                           | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ce/celestegame/package.nix                     | 2 +-
 pkgs/by-name/cg/cgminer/package.nix                         | 4 ++--
 pkgs/by-name/ch/chow-centaur/package.nix                    | 4 ++--
 pkgs/by-name/ch/chow-kick/package.nix                       | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix                 | 4 ++--
 pkgs/by-name/ci/cinnamon-screensaver/package.nix            | 3 ++-
 pkgs/by-name/cl/clanlib/package.nix                         | 4 ++--
 pkgs/by-name/cl/clipqr/package.nix                          | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                       | 4 ++--
 pkgs/by-name/cn/cnping/package.nix                          | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                         | 4 ++--
 pkgs/by-name/cu/curv/package.nix                            | 3 ++-
 pkgs/by-name/cw/cwm/package.nix                             | 4 ++--
 pkgs/by-name/da/daggerfall-unity/package.nix                | 4 ++--
 pkgs/by-name/da/darktile/package.nix                        | 4 ++--
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/de/delayarchitect/package.nix                  | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                        | 4 ++--
 pkgs/by-name/de/dexed/package.nix                           | 4 ++--
 pkgs/by-name/di/diopser/package.nix                         | 4 ++--
 pkgs/by-name/di/displaycal/package.nix                      | 3 ++-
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
 pkgs/by-name/et/etterna/package.nix                         | 3 ++-
 pkgs/by-name/eu/eureka-editor/package.nix                   | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                        | 4 ++--
 pkgs/by-name/fe/feh/package.nix                             | 3 ++-
 pkgs/by-name/fi/fire/package.nix                            | 4 ++--
 pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix    | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                         | 4 ++--
 pkgs/by-name/fo/focus/package.nix                           | 4 ++--
 pkgs/by-name/fo/foxotron/package.nix                        | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                         | 4 ++--
 pkgs/by-name/fv/fvwm2/package.nix                           | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                            | 4 ++--
 pkgs/by-name/gc/gcs/package.nix                             | 4 ++--
 pkgs/by-name/gl/glfw3/package.nix                           | 4 ++--
 pkgs/by-name/gl/glslviewer/package.nix                      | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                            | 3 ++-
 pkgs/by-name/go/go-hass-agent/package.nix                   | 3 ++-
 pkgs/by-name/go/go2tv/package.nix                           | 3 ++-
 pkgs/by-name/ha/hackedbox/package.nix                       | 4 ++--
 pkgs/by-name/he/helio-workstation/package.nix               | 3 ++-
 pkgs/by-name/he/helm/package.nix                            | 3 ++-
 pkgs/by-name/he/herbstluftwm/package.nix                    | 4 ++--
 pkgs/by-name/ho/hover/package.nix                           | 3 ++-
 pkgs/by-name/hs/hsetroot/package.nix                        | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/is/isle-portable/package.nix                   | 3 ++-
 pkgs/by-name/jg/jgmenu/package.nix                          | 3 ++-
 pkgs/by-name/ke/keyguard/package.nix                        | 4 ++--
 .../by-name/ke/keylight-controller-mschneider82/package.nix | 3 ++-
 pkgs/by-name/ke/keynav/package.nix                          | 4 ++--
 pkgs/by-name/ke/keyspersecond/package.nix                   | 4 ++--
 pkgs/by-name/ki/kitty/package.nix                           | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                        | 4 ++--
 pkgs/by-name/kr/krillinai/package.nix                       | 3 ++-
 pkgs/by-name/le/leftwm/package.nix                          | 4 ++--
 pkgs/by-name/le/legends-of-equestria/package.nix            | 3 ++-
 pkgs/by-name/li/libfakeXinerama/package.nix                 | 4 ++--
 pkgs/by-name/li/librearp-lv2/package.nix                    | 4 ++--
 pkgs/by-name/li/librearp/package.nix                        | 4 ++--
 pkgs/by-name/li/libuiohook/package.nix                      | 3 ++-
 pkgs/by-name/lo/looking-glass-client/package.nix            | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                          | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/ma/material-maker/package.nix                  | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/me/methane/package.nix                         | 4 ++--
 pkgs/by-name/mi/midivisualizer/package.nix                  | 4 ++--
 pkgs/by-name/mu/mup/package.nix                             | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/no/notion/package.nix                          | 4 ++--
 pkgs/by-name/nx/nx-libs/package.nix                         | 3 ++-
 pkgs/by-name/od/odin2/package.nix                           | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                       | 4 ++--
 pkgs/by-name/oi/oilrush/package.nix                         | 6 +++---
 pkgs/by-name/om/omnissa-horizon-client/package.nix          | 2 +-
 pkgs/by-name/op/open-vm-tools/package.nix                   | 4 ++--
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/op/openscenegraph/package.nix                  | 4 ++--
 pkgs/by-name/op/opensubdiv/package.nix                      | 3 ++-
 pkgs/by-name/pe/pekwm/package.nix                           | 4 ++--
 pkgs/by-name/pi/pinentry-dmenu/package.nix                  | 4 ++--
 pkgs/by-name/pl/plex-desktop/package.nix                    | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                       | 3 ++-
 pkgs/by-name/pl/plugdata/package.nix                        | 3 ++-
 pkgs/by-name/pl/pluginval/package.nix                       | 4 ++--
 pkgs/by-name/pm/pmenu/package.nix                           | 4 ++--
 pkgs/by-name/pr/prl-tools/package.nix                       | 3 ++-
 pkgs/by-name/pr/proteus/package.nix                         | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                          | 4 ++--
 pkgs/by-name/qu/quartz-wm/package.nix                       | 4 ++--
 pkgs/by-name/re/renoise/package.nix                         | 4 ++--
 pkgs/by-name/re/restish/package.nix                         | 3 ++-
 pkgs/by-name/ri/ripplerx/package.nix                        | 4 ++--
 pkgs/by-name/rl/rlaunch/package.nix                         | 4 ++--
 pkgs/by-name/rx/rx/package.nix                              | 3 ++-
 pkgs/by-name/ry/rymdport/package.nix                        | 3 ++-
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
 pkgs/by-name/so/socalabs-sid/package.nix                    | 3 ++-
 pkgs/by-name/so/socalabs-sn76489/package.nix                | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                    | 4 ++--
 pkgs/by-name/so/sonobus/package.nix                         | 4 ++--
 pkgs/by-name/sp/spice-vdagent/package.nix                   | 4 ++--
 pkgs/by-name/sp/spice/package.nix                           | 4 ++--
 pkgs/by-name/sr/srandrd/package.nix                         | 4 ++--
 pkgs/by-name/st/stochas/package.nix                         | 4 ++--
 pkgs/by-name/su/supersonic/package.nix                      | 3 ++-
 pkgs/by-name/su/surge-XT/package.nix                        | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                           | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/te/tev/package.nix                             | 3 ++-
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
 pkgs/by-name/ur/urdf-viz/package.nix                        | 5 +++--
 pkgs/by-name/va/vaporizer2/package.nix                      | 4 ++--
 pkgs/by-name/vl/vlc/package.nix                             | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix              | 3 ++-
 pkgs/by-name/vo/voxinput/package.nix                        | 3 ++-
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/we/weylus/package.nix                          | 3 ++-
 pkgs/by-name/wi/wiliwili/package.nix                        | 3 ++-
 pkgs/by-name/wi/windowmaker/package.nix                     | 4 ++--
 pkgs/by-name/wm/wmfs/package.nix                            | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                            | 4 ++--
 pkgs/by-name/wo/wonderdraft/package.nix                     | 3 ++-
 pkgs/by-name/wx/wxGTK31/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix                   | 4 ++--
 pkgs/by-name/x1/x11vnc/package.nix                          | 3 ++-
 pkgs/by-name/xd/xdotool/package.nix                         | 4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix                | 4 ++--
 pkgs/by-name/xf/xfdashboard/package.nix                     | 4 ++--
 pkgs/by-name/xi/xine-lib/package.nix                        | 6 +++---
 pkgs/by-name/xi/xine-ui/package.nix                         | 4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                       | 4 ++--
 pkgs/by-name/xm/xmenu/package.nix                           | 4 ++--
 pkgs/by-name/xn/xnotify/package.nix                         | 4 ++--
 pkgs/by-name/xo/xosd-xft/package.nix                        | 3 ++-
 pkgs/by-name/xp/xprompt/package.nix                         | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                    | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                            | 4 ++--
 pkgs/by-name/ys/ysfx/package.nix                            | 4 ++--
 pkgs/by-name/zl/zlcompressor/package.nix                    | 4 ++--
 pkgs/by-name/zl/zlequalizer/package.nix                     | 4 ++--
 pkgs/by-name/zl/zlsplitter/package.nix                      | 4 ++--
 pkgs/desktops/enlightenment/efl/default.nix                 | 3 ++-
 pkgs/development/compilers/flutter/engine/package.nix       | 3 ++-
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/embedded/arduino/arduino-core/default.nix  | 3 ++-
 pkgs/development/libraries/fltk/1.4.nix                     | 4 ++--
 pkgs/development/libraries/fltk/default.nix                 | 4 ++--
 pkgs/development/libraries/gtk/2.x.nix                      | 4 ++--
 pkgs/development/libraries/gtk/3.x.nix                      | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix                      | 3 ++-
 pkgs/development/libraries/libagar/default.nix              | 4 ++--
 pkgs/development/libraries/libopenshot-audio/default.nix    | 4 ++--
 pkgs/development/ocaml-modules/raylib/default.nix           | 4 ++--
 pkgs/development/python-modules/pyglet/default.nix          | 3 ++-
 pkgs/development/python-modules/screeninfo/default.nix      | 4 ++--
 pkgs/development/python-modules/wxpython/4.2.nix            | 4 ++--
 pkgs/development/tools/godot/3/default.nix                  | 4 ++--
 pkgs/development/tools/godot/common.nix                     | 4 ++--
 pkgs/os-specific/linux/conky/default.nix                    | 4 ++--
 .../os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                             | 2 +-
 pkgs/top-level/nim-overrides.nix                            | 4 ++--
 244 files changed, 486 insertions(+), 432 deletions(-)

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
diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index b26f7817e78f..68f65d1657ad 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -14,6 +14,7 @@
   sfml,
   udev,
   xorg,
+  libxinerama,
   libxext,
   libx11,
   libsm,
@@ -49,7 +50,7 @@ mkLibretroCore {
     libx11
     libxext
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
     libpthread-stubs
diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index 71147cb785d7..550c3cbf9cb5 100644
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
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 6326d69d9c3a..c6ee7f83ce96 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation (
         ++ lib.optional fontconfigSupport pkgs.fontconfig
         ++ lib.optional alsaSupport pkgs.alsa-lib
         ++ lib.optional pulseaudioSupport pkgs.libpulseaudio
-        ++ lib.optional (xineramaSupport && x11Support) pkgs.xorg.libXinerama
+        ++ lib.optional (xineramaSupport && x11Support) pkgs.libxinerama
         ++ lib.optional udevSupport pkgs.udev
         ++ lib.optional vulkanSupport (
           if stdenv.hostPlatform.isDarwin then moltenvk else pkgs.vulkan-loader
diff --git a/pkgs/applications/graphics/imlibsetroot/default.nix b/pkgs/applications/graphics/imlibsetroot/default.nix
index aaab8f811c93..a019120e2fc6 100644
--- a/pkgs/applications/graphics/imlibsetroot/default.nix
+++ b/pkgs/applications/graphics/imlibsetroot/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXinerama,
+  libxinerama,
   imlib2,
 }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     imlib2
-    libXinerama
+    libxinerama
   ];
 
   buildPhase = ''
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
index c68a5e5c498a..2ab6bbe24d77 100644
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
@@ -53,7 +53,7 @@ let
       fontconfig
       zlib
       qtquickcontrols2
-      libXinerama
+      libxinerama
       libxcb
       libsm
       libXi
@@ -110,7 +110,7 @@ buildFHSEnv {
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
diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index 6570070d1875..2769d5a58ccc 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -13,7 +13,7 @@
   libx11,
   libxdmcp,
   libxext,
-  libXinerama,
+  libxinerama,
   libXrandr,
   libXtst,
   libei,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libXtst
-    libXinerama
+    libxinerama
     libXrandr
     libxdmcp
     libice
diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index 39445487601e..0da5b4af7a4b 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -20,6 +20,7 @@
   freetype,
   pugixml,
   xorg,
+  libxinerama,
   libxcursor,
   nix-update-script,
 }:
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     pugixml
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     libxcursor
   ];
 
diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index 3ee7aa78f9ab..3b5db46b2d8f 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -9,6 +9,7 @@
     "netclient"
   ],
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
 }:
@@ -35,7 +36,7 @@ buildGoModule rec {
     libx11
     libxcursor
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
   ];
 
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 92cf177c4bfe..1dd13be7196a 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxaw,
@@ -224,7 +225,7 @@ stdenv.mkDerivation rec {
     xorg.libXScrnSaver
     libxext
     libxfixes
-    xorg.libXinerama
+    libxinerama
     xorg.libXmu
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 08f1b03490fd..865272e7480f 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -39,6 +39,7 @@
   ant,
   cups,
   xorg,
+  libxinerama,
   libxext,
   libxdmcp,
   libxaw,
@@ -444,7 +445,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxdmcp
       libxext
       xorg.libXi
-      xorg.libXinerama
+      libxinerama
       xorg.libXtst
       libabw
       libargon2
diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
index 695cfb9ef1a8..76b935820f9f 100644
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
     fltk13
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
index 3fac84676601..a5f9b7301ee6 100644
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
index ffd11f5bcf99..f1fe2188c9b3 100644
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
@@ -79,7 +79,7 @@ mkDerivation rec {
     libXrandr
     libXvMC
     libXmu
-    libXinerama
+    libxinerama
     libXxf86vm
     libXmu
     libuuid
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 78b9af818ed4..0fb7d200fe1a 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -8,6 +8,7 @@
   obs-studio,
   qtbase,
   xorg,
+  libxinerama,
   libxext,
   libxdmcp,
   libxau,
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     xorg.libXi
     xorg.libXt
-    xorg.libXinerama
+    libxinerama
     libxkbcommon
     libxkbfile
   ];
diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index 78f31b3cd5e1..876bc53d7966 100644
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
index 55f0230ab04b..66fe8f4eded6 100644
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
index 18bcd0e926e6..d90c8d6827f1 100644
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
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 29602d2284b8..0aa8f0fb8d5c 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -159,7 +159,7 @@ rec {
         zlib
         gdk-pixbuf
 
-        xorg.libXinerama
+        libxinerama
         libxdamage
         libxcursor
         xorg.libXrender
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
diff --git a/pkgs/by-name/ac/activate-linux/package.nix b/pkgs/by-name/ac/activate-linux/package.nix
index f992d5bbf4fc..f4181cd56452 100644
--- a/pkgs/by-name/ac/activate-linux/package.nix
+++ b/pkgs/by-name/ac/activate-linux/package.nix
@@ -4,6 +4,7 @@
   lib,
   pkg-config,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libx11,
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXt
     xorgproto
diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
index 74ea2996b0ed..46682683fec5 100644
--- a/pkgs/by-name/ad/adlplug/package.nix
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -10,7 +10,7 @@
   freetype,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxext,
   libxcursor,
 
@@ -96,7 +96,7 @@ stdenv.mkDerivation {
     freetype
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
   ]
diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index ca4a1705ab44..77acc637a410 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   alsa-lib,
   xorg,
+  libxinerama,
   libxext,
   libxdmcp,
   libxcursor,
@@ -107,7 +108,7 @@ stdenv.mkDerivation {
     libxcomposite
     libxcursor
     libxext
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index d0b290710d29..9235fcaa0c50 100644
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
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 393986b7cb87..5918c17b3b81 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -60,6 +60,7 @@
   wafHook,
   xjadeo,
   xorg,
+  libxinerama,
   optimize ? true, # disable to print Lua DSP script output to stdout
   videoSupport ? true,
 }:
@@ -164,7 +165,7 @@ stdenv.mkDerivation (
       suil
       taglib
       vamp-plugin-sdk
-      xorg.libXinerama
+      libxinerama
       xorg.libXrandr
     ]
     ++ lib.optionals videoSupport [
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
diff --git a/pkgs/by-name/as/astromenace/package.nix b/pkgs/by-name/as/astromenace/package.nix
index f6981b32ebfd..38960e4bc225 100644
--- a/pkgs/by-name/as/astromenace/package.nix
+++ b/pkgs/by-name/as/astromenace/package.nix
@@ -6,7 +6,7 @@
   cmake,
   ninja,
   makeWrapper,
-  xorg,
+  libxinerama,
   libx11,
   libice,
   libGLU,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libice
     libx11
-    xorg.libXinerama
+    libxinerama
     libGLU
     libGL
     SDL2
diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
index ddb2e6203546..37d749a086a7 100644
--- a/pkgs/by-name/be/bemenu/package.nix
+++ b/pkgs/by-name/be/bemenu/package.nix
@@ -17,7 +17,7 @@
   wayland-protocols,
   wayland-scanner,
   x11Support ? stdenv.hostPlatform.isLinux,
-  xorg,
+  libxinerama,
   libxft,
   libxdmcp,
   libx11,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals x11Support [
     libx11
-    xorg.libXinerama
+    libxinerama
     libxft
     libxdmcp
     libpthread-stubs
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
index 06a250926b84..82a6982dc723 100644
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
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     # List obtained from https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
     libXScrnSaver
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.makeLibraryPath [
       libx11
       libXrandr
-      libXinerama
+      libxinerama
       libxext
       libxcursor
       libXScrnSaver
diff --git a/pkgs/by-name/bg/bgs/package.nix b/pkgs/by-name/bg/bgs/package.nix
index d3292eaef638..609e995f11dc 100644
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
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
 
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
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 5be373236aa5..bd3740f5bfb6 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -38,7 +38,7 @@ let
             libxdmcp
             libxext
             xorg.libXi
-            xorg.libXinerama
+            libxinerama
             xorg.libXmu
             xorg.libXrandr
             xorg.libXrender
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
index 4faf9f3da5bb..d35c7c64ca14 100644
--- a/pkgs/by-name/bs/bspwm/package.nix
+++ b/pkgs/by-name/bs/bspwm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libxcb,
-  libXinerama,
+  libxinerama,
   xcbutil,
   xcbutilkeysyms,
   xcbutilwm,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxcb
-    libXinerama
+    libxinerama
     xcbutil
     xcbutilkeysyms
     xcbutilwm
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 3c119e1baf70..d0ee58837f27 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -6,7 +6,7 @@
   bison,
   ksh,
   perl,
-  libXinerama,
+  libxinerama,
   libXt,
   libxext,
   libtirpc,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXinerama
+    libxinerama
     libXt
     libxext
     libtirpc
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index a3a416520df9..b1a1eed19ee1 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -139,7 +139,7 @@ buildFHSEnv {
       libxext
       libxcb
       libxcursor
-      xorg.libXinerama
+      libxinerama
       xorg.libXi
       xorg.libXrandr
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/cg/cgminer/package.nix b/pkgs/by-name/cg/cgminer/package.nix
index 453c8ca4783c..8a4d6bb1a164 100644
--- a/pkgs/by-name/cg/cgminer/package.nix
+++ b/pkgs/by-name/cg/cgminer/package.nix
@@ -11,7 +11,7 @@
   ocl-icd,
   opencl-headers,
   libusb1,
-  xorg,
+  libxinerama,
   libxext,
   libx11,
   jansson,
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     opencl-headers
     libx11
     libxext
-    xorg.libXinerama
+    libxinerama
     jansson
     libusb1
   ];
diff --git a/pkgs/by-name/ch/chow-centaur/package.nix b/pkgs/by-name/ch/chow-centaur/package.nix
index 6db5c95a84d5..a8ce04482289 100644
--- a/pkgs/by-name/ch/chow-centaur/package.nix
+++ b/pkgs/by-name/ch/chow-centaur/package.nix
@@ -10,7 +10,7 @@
   xcbutilkeysyms,
   xcbutil,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   alsa-lib,
   libjack2,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutilkeysyms
     xcbutil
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
diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index 564cc23e3118..e4268c52cd6c 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -23,6 +23,7 @@
   cairo,
   xdotool,
   xorg,
+  libxinerama,
   libxext,
   libx11,
   iso-flags-png-320x240,
@@ -64,7 +65,7 @@ stdenv.mkDerivation rec {
     glib
 
     libxext
-    xorg.libXinerama
+    libxinerama
     libx11
     xorg.libXrandr
 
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
diff --git a/pkgs/by-name/cn/cnping/package.nix b/pkgs/by-name/cn/cnping/package.nix
index f92d8011fce6..5ad90e9a4a7e 100644
--- a/pkgs/by-name/cn/cnping/package.nix
+++ b/pkgs/by-name/cn/cnping/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libglvnd,
-  xorg,
+  libxinerama,
   libxext,
   libx11,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libglvnd
-    xorg.libXinerama
+    libxinerama
     libxext
     libx11
   ];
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
diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index cdfa05c7d121..3d485f9c4160 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -13,6 +13,7 @@
   openexr,
   onetbb,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libx11,
@@ -53,7 +54,7 @@ stdenv.mkDerivation {
     libxcursor
     libxext
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/cw/cwm/package.nix b/pkgs/by-name/cw/cwm/package.nix
index de605b077d4a..b57ba4d2bc07 100644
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
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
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
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 55efeff8e393..afcca3b0f827 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxdamage,
@@ -239,7 +240,7 @@ buildFHSEnv {
       libxext
       libxfixes
       xorg.libXi
-      xorg.libXinerama
+      libxinerama
       xorg.libXrandr
       xorg.libXrender
       xorg.libXt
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
diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index 9f73962e0e10..54af31654e70 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -6,6 +6,7 @@
   gtk3,
   librsvg,
   xorg,
+  libxinerama,
   libxext,
   libx11,
   argyllcms,
@@ -46,7 +47,7 @@ python3.pkgs.buildPythonApplication rec {
     libx11
     xorg.libXxf86vm
     libxext
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
index 80672093d5e4..53f430b836c0 100644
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
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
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
index f7d2b256b0b0..6a414597161d 100644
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
index ecd4e33f410f..36b3cafcac68 100644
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
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxft
-    libXinerama
+    libxinerama
     libXpm
   ];
 
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 389c962eefee..5db1ea282811 100644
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
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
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
index 7cc043813f07..af35532475ed 100644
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
diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index a1921830c9f2..d62aeba34bf5 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -10,6 +10,7 @@
   openssl,
   libGLU,
   xorg,
+  libxinerama,
   libxext,
   libx11,
   alsa-lib,
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libogg
     sse2neon
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     libx11
     libxext # Needed for DPMS
diff --git a/pkgs/by-name/eu/eureka-editor/package.nix b/pkgs/by-name/eu/eureka-editor/package.nix
index e27027ae21f2..c611c410683f 100644
--- a/pkgs/by-name/eu/eureka-editor/package.nix
+++ b/pkgs/by-name/eu/eureka-editor/package.nix
@@ -5,7 +5,7 @@
   fltk,
   zlib,
   xdg-utils,
-  xorg,
+  libxinerama,
   libjpeg,
   libGLU,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     zlib
     xdg-utils
     libjpeg
-    xorg.libXinerama
+    libxinerama
     libGLU
   ];
 
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 12b71ce7ed7c..7fcd253e1565 100644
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
@@ -249,7 +249,7 @@ let
         libxcursor
         libxext
         libXi
-        libXinerama
+        libxinerama
         libXrandr
         libpulseaudio
         libxkbcommon
diff --git a/pkgs/by-name/fe/feh/package.nix b/pkgs/by-name/fe/feh/package.nix
index 471371150734..826d0e225a86 100644
--- a/pkgs/by-name/fe/feh/package.nix
+++ b/pkgs/by-name/fe/feh/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   xorg,
+  libxinerama,
   libx11,
   imlib2Full,
   libjpeg,
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorg.libXt
     libx11
-    xorg.libXinerama
+    libxinerama
     imlib2Full
     libjpeg
     libpng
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
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 21d05cb851a2..3855544c1a6e 100644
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
index 5ea55d815756..d67f54e42c76 100644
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
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     libXi
     libxext
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 18727cb15710..bcd13eda042a 100644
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
index 532aa453c8c0..7479867c471b 100644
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
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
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
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 9044abda532b..45d0bfb129db 100644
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
index 66a5bb43adf5..11ce258c0497 100644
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
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     libXi
     libxext
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index b44966dd2aa6..a0a2247b7a72 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libGLU,
   xorg,
+  libxinerama,
   libxft,
   libxfixes,
   libxext,
@@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxext
     libxft
-    xorg.libXinerama
+    libxinerama
     libx11
     libsm
     libice
diff --git a/pkgs/by-name/go/go-hass-agent/package.nix b/pkgs/by-name/go/go-hass-agent/package.nix
index 47af63889bc3..fa0e98148525 100644
--- a/pkgs/by-name/go/go-hass-agent/package.nix
+++ b/pkgs/by-name/go/go-hass-agent/package.nix
@@ -9,6 +9,7 @@
   writableTmpDirAsHomeHook,
   libglvnd,
   xorg,
+  libxinerama,
   libxcursor,
   go,
   nix-update-script,
@@ -55,7 +56,7 @@ buildGoModule (finalAttrs: {
     libglvnd
     libxcursor
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
   ];
diff --git a/pkgs/by-name/go/go2tv/package.nix b/pkgs/by-name/go/go2tv/package.nix
index b9c4071ced22..ef56dd4d5960 100644
--- a/pkgs/by-name/go/go2tv/package.nix
+++ b/pkgs/by-name/go/go2tv/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libx11,
@@ -30,7 +31,7 @@ buildGoModule rec {
     libx11
     libxcursor
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     xorg.libXi
     libxext
     xorg.libXxf86vm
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
diff --git a/pkgs/by-name/he/helio-workstation/package.nix b/pkgs/by-name/he/helio-workstation/package.nix
index a5b56dc35f50..00ab3186f2a1 100644
--- a/pkgs/by-name/he/helio-workstation/package.nix
+++ b/pkgs/by-name/he/helio-workstation/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   freetype,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libxcomposite,
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
     freetype
     libx11
     libxext
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     libxcursor
     libxcomposite
diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
index f9f41d9ffee4..55c9f72af5d7 100644
--- a/pkgs/by-name/he/helm/package.nix
+++ b/pkgs/by-name/he/helm/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libxcomposite,
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxext
-    xorg.libXinerama
+    libxinerama
     xorg.libXrender
     xorg.libXrandr
     freetype
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 71bfde328039..54c27e80279e 100644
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
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXinerama
+    libxinerama
     libXrandr
     libxft
     libXrender
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index caa3817daaa3..d67dac84a9a2 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   roboto,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxcursor,
@@ -30,7 +31,7 @@ let
     libxcursor.dev
     libxext.dev
     xorg.libXi.dev
-    xorg.libXinerama.dev
+    libxinerama.dev
     xorg.libXrandr.dev
     xorg.libXrender.dev
     libxfixes.dev
diff --git a/pkgs/by-name/hs/hsetroot/package.nix b/pkgs/by-name/hs/hsetroot/package.nix
index 4e6db449e4b6..6c50f0c8cc3f 100644
--- a/pkgs/by-name/hs/hsetroot/package.nix
+++ b/pkgs/by-name/hs/hsetroot/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   imlib2,
   libx11,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     imlib2
     libx11
-    libXinerama
+    libxinerama
   ];
 
   postPatch = lib.optionalString (!stdenv.cc.isGNU) ''
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index bdeff963a563..6c15f149d4a4 100644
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
@@ -43,7 +43,7 @@ let
     libXrender
     fontconfig
     libxft
-    libXinerama
+    libxinerama
     stdenv.cc.cc
     libnotify
     glib
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 8c6ec339f924..7c4689ab0a66 100644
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
diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index b4131fe26f63..821c9eb132ba 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -11,6 +11,7 @@
 
   # Build Inputs
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxcursor,
@@ -72,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrender
     libxfixes
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     libxcursor
     wayland
     libxkbcommon
diff --git a/pkgs/by-name/jg/jgmenu/package.nix b/pkgs/by-name/jg/jgmenu/package.nix
index ce599c2efc51..bb80bc9ba856 100644
--- a/pkgs/by-name/jg/jgmenu/package.nix
+++ b/pkgs/by-name/jg/jgmenu/package.nix
@@ -10,6 +10,7 @@
   libxml2,
   menu-cache,
   xorg,
+  libxinerama,
   makeWrapper,
   enableXfcePanelApplet ? false,
   xfce4-panel,
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
     librsvg
     libxml2
     menu-cache
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     python3Packages.python
   ]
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
diff --git a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
index 7613f3f6bc4b..50d267225619 100644
--- a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
+++ b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
@@ -6,6 +6,7 @@
   nssmdns,
   pkg-config,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libx11,
@@ -37,7 +38,7 @@ buildGoModule rec {
     libxcursor
     libxext
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
     xinput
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
index 2e38858de334..cddbd33ae2b3 100644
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
diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
index 9eec01802088..9d5d526998fd 100644
--- a/pkgs/by-name/kr/krillinai/package.nix
+++ b/pkgs/by-name/kr/krillinai/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
   libGL,
@@ -27,7 +28,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    xorg.libXinerama
+    libxinerama
     xorg.libXxf86vm
     libxcursor
     xorg.libXrandr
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
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 649bcf7ed41d..14e07f76f862 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxdmcp,
@@ -81,7 +82,7 @@ let
     libxcursor
     xorg.libXrender
     libxfixes
-    xorg.libXinerama
+    libxinerama
     xorg.libXi
     xorg.libXrandr
     xorg.libXScrnSaver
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
index 1f902b807ed6..3d5832b0b4ab 100644
--- a/pkgs/by-name/li/librearp-lv2/package.nix
+++ b/pkgs/by-name/li/librearp-lv2/package.nix
@@ -10,7 +10,7 @@
   xcbutilkeysyms,
   xcbutil,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   alsa-lib,
   libjack2,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutilkeysyms
     xcbutil
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/li/librearp/package.nix b/pkgs/by-name/li/librearp/package.nix
index 541eaabb9294..864ccc336759 100644
--- a/pkgs/by-name/li/librearp/package.nix
+++ b/pkgs/by-name/li/librearp/package.nix
@@ -10,7 +10,7 @@
   xcbutilkeysyms,
   xcbutil,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxcursor,
   alsa-lib,
   libjack2,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutilkeysyms
     xcbutil
     libXrandr
-    libXinerama
+    libxinerama
     libxcursor
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index fde7970d5720..04a7e7fd53cd 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   xinput,
   xorg,
+  libxinerama,
   libxext,
   libxdmcp,
   libxau,
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
     libxau
     libxdmcp
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXt
     xorg.libXtst
     libxext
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
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index aab89ce21e36..a573b9fcbf0c 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -35,7 +35,7 @@ let
       libxext
       libxdmcp
       xorg.libXxf86vm
-      xorg.libXinerama
+      libxinerama
       libsm
       xorg.libXv
       libxaw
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
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 47aded7c4ffd..e3d9015620f1 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxdamage,
@@ -134,7 +135,7 @@ stdenv.mkDerivation {
     libxext
     libxfixes
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXmu
     xorg.libXrandr
     xorg.libXrender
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
index 30ed743f113a..51af75bd22f1 100644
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
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index b8819d074b94..db1443b8156f 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -30,7 +30,7 @@
   libXrender,
   libxcb,
   libXrandr,
-  libXinerama,
+  libxinerama,
   libxau,
   libinput,
   libdrm,
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrender
     libxcb
     libXrandr
-    libXinerama
+    libxinerama
     libxau
   ];
 
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 12ef4497366b..6a0d2dd00b5c 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxext,
   libxft,
-  libXinerama,
+  libxinerama,
   libXrandr,
   lua,
   makeWrapper,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXinerama
+    libxinerama
     libXrandr
     lua
     readline
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index a2ad5211dc58..823c65595dde 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  libxinerama,
   libxfont_2,
   libxext,
   libxdmcp,
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxext
     libxfont_2
-    xorg.libXinerama
+    libxinerama
     xorg.libXpm
     xorg.libXrandr
     xorg.libXtst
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
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 1653501d3a76..cd58b8735cd9 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -107,7 +107,7 @@ let
           libxcursor
           libxext
           xorg.libXi
-          xorg.libXinerama
+          libxinerama
           libxkbfile
           xorg.libXrandr
           xorg.libXrender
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
index b04777fbf282..4389c1c6a6ee 100644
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
index acb421f1725c..8d6be3ff8dc5 100644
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
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libx11
-      libXinerama
+      libxinerama
       libXrandr
       libGLU
       libGL
diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index 4404dff67da0..591781980a48 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -6,6 +6,7 @@
   cmake,
   pkg-config,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
   libGLU,
@@ -54,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXrandr
       xorg.libXxf86vm
       libxcursor
-      xorg.libXinerama
+      libxinerama
       xorg.libXi
     ]
     ++ lib.optionals (openclSupport && stdenv.hostPlatform.isLinux) [
diff --git a/pkgs/by-name/pe/pekwm/package.nix b/pkgs/by-name/pe/pekwm/package.nix
index 8e04b4dc2e53..1f22d2240c7d 100644
--- a/pkgs/by-name/pe/pekwm/package.nix
+++ b/pkgs/by-name/pe/pekwm/package.nix
@@ -7,7 +7,7 @@
   grep,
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
 
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 845923e2898c..7caccf7baab6 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxinerama,
   libxdamage,
   libxcomposite,
   xrandr,
@@ -71,7 +72,7 @@ let
       stdenv.cc.cc
       libxcomposite
       libxdamage
-      xorg.libXinerama
+      libxinerama
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index 7f0fd07966eb..5fa6d3534b56 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxinerama,
   libxdamage,
   libxcomposite,
   xrandr,
@@ -71,7 +72,7 @@ let
       stdenv.cc.cc
       libxcomposite
       libxdamage
-      xorg.libXinerama
+      libxinerama
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 365adc2a11b1..401a95819b10 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -13,6 +13,7 @@
   zenity,
   curl,
   xorg,
+  libxinerama,
   libxext,
   libxdmcp,
   libxcursor,
@@ -68,7 +69,7 @@ stdenv.mkDerivation {
     libx11
     libxcursor
     libxext
-    xorg.libXinerama
+    libxinerama
     xorg.libXrender
     xorg.libXrandr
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
 
diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 5b7ff39e1ca3..377f1a9ac97f 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -20,6 +20,7 @@
   util-linux,
   wayland,
   xorg,
+  libxinerama,
   libxext,
   libxcomposite,
   libx11,
@@ -74,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     xorg.libXrandr
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
   ];
 
   runtimeDependencies = [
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
index a6003953c5cc..d40c6505829e 100644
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
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index d8adf205c63b..692a862e0a1f 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -6,6 +6,7 @@
   restish,
   testers,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
 }:
@@ -27,7 +28,7 @@ buildGoModule rec {
     libx11
     libxcursor
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index ca835cfb6263..0282bf0ee061 100644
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
 
diff --git a/pkgs/by-name/rl/rlaunch/package.nix b/pkgs/by-name/rl/rlaunch/package.nix
index e31d2ad391f9..5ce9d370b7a8 100644
--- a/pkgs/by-name/rl/rlaunch/package.nix
+++ b/pkgs/by-name/rl/rlaunch/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  xorg,
+  libxinerama,
   libxft,
   libx11,
 }:
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
       lib.makeLibraryPath [
         libx11
         libxft
-        xorg.libXinerama
+        libxinerama
       ]
     } $out/bin/rlaunch
   '';
diff --git a/pkgs/by-name/rx/rx/package.nix b/pkgs/by-name/rx/rx/package.nix
index 85bd2b566811..4c1c8484cdb6 100644
--- a/pkgs/by-name/rx/rx/package.nix
+++ b/pkgs/by-name/rx/rx/package.nix
@@ -7,6 +7,7 @@
   cmake,
   pkg-config,
   xorg ? null,
+  libxinerama,
   libxext,
   libxcursor,
   libx11,
@@ -36,7 +37,7 @@ rustPlatform.buildRustPackage rec {
     # glfw-sys dependencies:
     libx11
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     libxcursor
     xorg.libXi
     libxext
diff --git a/pkgs/by-name/ry/rymdport/package.nix b/pkgs/by-name/ry/rymdport/package.nix
index 70766d0eae0a..b2c7a8a45339 100644
--- a/pkgs/by-name/ry/rymdport/package.nix
+++ b/pkgs/by-name/ry/rymdport/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libGL,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libx11,
@@ -33,7 +34,7 @@ buildGoModule rec {
     libxcursor
     libxext
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
   ];
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index b4efe500a083..1953c6f27a77 100644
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
index 48eb0c583fa5..ba68a6becf1c 100644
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
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     imlib2
     libx11
-    libXinerama
+    libxinerama
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index eee5f5f50fbb..cd4e4d842f33 100644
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
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxcomposite
-    libXinerama
+    libxinerama
     libbsd
   ];
 
diff --git a/pkgs/by-name/se/setroot/package.nix b/pkgs/by-name/se/setroot/package.nix
index 53d7cd311648..2c4656038817 100644
--- a/pkgs/by-name/se/setroot/package.nix
+++ b/pkgs/by-name/se/setroot/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   fetchpatch,
   enableXinerama ? true,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libx11
     imlib2
   ]
-  ++ lib.optionals enableXinerama [ libXinerama ];
+  ++ lib.optionals enableXinerama [ libxinerama ];
 
   buildFlags = [ (if enableXinerama then "xinerama=1" else "xinerama=0") ];
 
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index fc1ad700e96e..f2a29e0bab62 100644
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
index fec3b7b422e6..929e6c58ce45 100644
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
index cbbead688e5f..3dd316d9e20a 100644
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
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index 75865539ce37..aef884b3a531 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   xorg,
+  libxinerama,
   libxdmcp,
   libxcursor,
   libxcomposite,
@@ -79,7 +80,7 @@ stdenv.mkDerivation {
     libx11
     libxcomposite
     libxcursor
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXtst
     libxdmcp
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 59727de91c7f..896117bcb531 100644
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
index 591a165b6b06..d809de05e8f2 100644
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
index f68ebba9cf24..beca4dcc07a2 100644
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
index 894d021fc2fe..18651bc05499 100644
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
index 7f9bf4dfbd06..5803e09d0b69 100644
--- a/pkgs/by-name/sr/srandrd/package.nix
+++ b/pkgs/by-name/sr/srandrd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libXrandr,
-  libXinerama,
+  libxinerama,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/st/stochas/package.nix b/pkgs/by-name/st/stochas/package.nix
index a389c95008f3..f806bd33d801 100644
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
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libXrandr
-    libXinerama
+    libxinerama
     libxext
     libxcursor
     freetype
diff --git a/pkgs/by-name/su/supersonic/package.nix b/pkgs/by-name/su/supersonic/package.nix
index 427606e9463a..583476394174 100644
--- a/pkgs/by-name/su/supersonic/package.nix
+++ b/pkgs/by-name/su/supersonic/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   desktopToDarwinBundle,
   xorg,
+  libxinerama,
   libxext,
   libxcursor,
   libx11,
@@ -53,7 +54,7 @@ buildGoModule rec {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && !waylandSupport) [
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     libxcursor
     xorg.libXi
     libxext
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index 063eb20a353a..253dd7c6a96a 100644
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
index 6172c9977f35..105149ca733f 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -20,7 +20,7 @@
   libXi,
   libXtst,
   libXrandr,
-  libXinerama,
+  libxinerama,
   xkeyboardconfig,
   xinput,
   avahi-compat,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     libXi
     libXtst
     libXrandr
-    libXinerama
+    libxinerama
     libxkbfile
     xinput
     avahi-compat
diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
index 3e0f3fa4bd72..4c167230772f 100644
--- a/pkgs/by-name/te/tev/package.nix
+++ b/pkgs/by-name/te/tev/package.nix
@@ -16,6 +16,7 @@
   wayland-protocols,
   wayland-scanner,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
 }:
@@ -66,7 +67,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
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
index e87f973a41fc..14933aa23ccb 100644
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
index af098ca00d67..d6e77af8640d 100644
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
index 4532b1baacb5..b516b6586020 100644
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
index cedbf6bb79cd..7a36f8edd685 100644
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
index 5ca3af4ee0df..f621aef12b7c 100644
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
diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
index bb7aadfe5760..bea2a3b65921 100644
--- a/pkgs/by-name/ur/urdf-viz/package.nix
+++ b/pkgs/by-name/ur/urdf-viz/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   libGL,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
   lib,
@@ -44,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     libxcursor
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     xorg.libXi
   ];
 
@@ -54,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     libxcursor
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     xorg.libXi
   ];
 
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
index ddca9b1840f8..e2b9009cd909 100644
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
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 75a653bcf1a3..e6eaef29eb46 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxinerama,
   libxft,
   libxfixes,
   libxext,
@@ -124,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxft
-    xorg.libXinerama
+    libxinerama
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/vo/voxinput/package.nix b/pkgs/by-name/vo/voxinput/package.nix
index ab97fb821c6d..85f1fe5c32c3 100644
--- a/pkgs/by-name/vo/voxinput/package.nix
+++ b/pkgs/by-name/vo/voxinput/package.nix
@@ -7,6 +7,7 @@
   dotool,
   libGL,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
   libxkbcommon,
@@ -43,7 +44,7 @@ buildGoModule (finalAttrs: {
     libx11.dev
     libxcursor
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXxf86vm
     libxkbcommon
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index e1a4d1022837..d197ee7e9821 100644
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
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals withX [
       libXi
-      libXinerama
+      libxinerama
       libxft
       libxfixes
       libXtst
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index 4727d8cfde54..e18c7ac78505 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxinerama,
   libxft,
   libxfixes,
   libxext,
@@ -49,7 +50,7 @@ rustPlatform.buildRustPackage {
     gst_all_1.gst-plugins-base
     libxext
     libxft
-    xorg.libXinerama
+    libxinerama
     libxcursor
     xorg.libXrender
     libxfixes
diff --git a/pkgs/by-name/wi/wiliwili/package.nix b/pkgs/by-name/wi/wiliwili/package.nix
index 11d34a9505a8..02f7994ab7b5 100644
--- a/pkgs/by-name/wi/wiliwili/package.nix
+++ b/pkgs/by-name/wi/wiliwili/package.nix
@@ -14,6 +14,7 @@
   wayland,
   egl-wayland,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
 }:
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     egl-wayland
     libx11
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
     libxcursor
     xorg.libXi
   ];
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
diff --git a/pkgs/by-name/wo/wonderdraft/package.nix b/pkgs/by-name/wo/wonderdraft/package.nix
index b40fa1a4f17b..378f674113c5 100644
--- a/pkgs/by-name/wo/wonderdraft/package.nix
+++ b/pkgs/by-name/wo/wonderdraft/package.nix
@@ -4,6 +4,7 @@
   requireFile,
   dpkg,
   xorg,
+  libxinerama,
   libxcursor,
   libx11,
   libGL,
@@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
     let
       libPath = lib.makeLibraryPath [
         libxcursor
-        xorg.libXinerama
+        libxinerama
         xorg.libXrandr
         libx11
         xorg.libXi
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index 84b1ffe270fa..f1d972666758 100644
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
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     gtk3
     libsm
-    libXinerama
+    libxinerama
     libXtst
     libXxf86vm
     xorgproto
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index b853b4c4c337..6668310274a9 100644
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
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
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
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index a2ac43061d9d..e17174af3560 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxdamage,
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libjpeg
     xorg.libXtst
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     libxext
     xorg.libXi
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 20604ec21901..0f578e90b825 100644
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
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     libXtst
     xorgproto
     libXi
-    libXinerama
+    libxinerama
     libxkbcommon
     libxext
   ];
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index b4294ff08559..02976ec3c7a7 100644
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
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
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
index 6da0116cc088..ca892d5fdcda 100644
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
index 4bbb31d8d891..db625e9b2f28 100644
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
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     imlib2
     libx11
     libxft
-    libXinerama
+    libxinerama
   ];
 
   postPatch =
diff --git a/pkgs/by-name/xo/xosd-xft/package.nix b/pkgs/by-name/xo/xosd-xft/package.nix
index f42cb405acc3..ee0917a01ce3 100644
--- a/pkgs/by-name/xo/xosd-xft/package.nix
+++ b/pkgs/by-name/xo/xosd-xft/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   pkg-config,
   xorg,
+  libxinerama,
   libxft,
 }:
 
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxft
     xorg.libXrandr
-    xorg.libXinerama
+    libxinerama
   ];
 
   nativeInstallCheckInputs = [
diff --git a/pkgs/by-name/xp/xprompt/package.nix b/pkgs/by-name/xp/xprompt/package.nix
index ee057b98789a..bac50ca0d997 100644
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
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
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
index 84debee8834e..a26c8fd374f6 100644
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
index d0b81177dc8b..43807ac3ec61 100644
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
index 7be05252679f..6768d823db98 100644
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
index 900ef147abfe..eb7042122927 100644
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
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 4822314699f4..ded6099a1780 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxdamage,
@@ -147,7 +148,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     xorg.libXi
-    xorg.libXinerama
+    libxinerama
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 72f918927341..f94b0aff6e89 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  libxinerama,
   libxfixes,
   libxext,
   libxcursor,
@@ -125,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
               libxcursor
               xorg.libXrandr
               xorg.libXrender
-              xorg.libXinerama
+              libxinerama
               xorg.libXi
               libxext
               libxfixes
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
diff --git a/pkgs/development/embedded/arduino/arduino-core/default.nix b/pkgs/development/embedded/arduino/arduino-core/default.nix
index 4528b6b0f0e8..2b85d74d9e8a 100644
--- a/pkgs/development/embedded/arduino/arduino-core/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-core/default.nix
@@ -20,6 +20,7 @@
   upx,
   fontconfig,
   xorg,
+  libxinerama,
   libxft,
   libxext,
   libx11,
@@ -82,7 +83,7 @@ let
     libx11
     libxext
     libxft
-    xorg.libXinerama
+    libxinerama
     xorg.libXxf86vm
     zlib
   ];
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index 3d4bddb9d512..12d78c9d0324 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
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
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 05243024ab10..8e536db065aa 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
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
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 9b6d0230f8b3..7d531176d3a9 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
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
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index d38ffd221b5b..8932b1d97f71 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libxinerama,
   libxfixes,
   libxdamage,
   libxcursor,
@@ -188,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
   ]
   ++ lib.optionals xineramaSupport [
-    xorg.libXinerama
+    libxinerama
   ]
   ++ lib.optionals cupsSupport [
     cups
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index ee4f7f15a0cf..2f119e460e25 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -25,6 +25,7 @@
   fribidi,
   harfbuzz,
   xorg,
+  libxinerama,
   libxdamage,
   libxcursor,
   libsm,
@@ -162,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
   ]
   ++ lib.optionals xineramaSupport [
-    xorg.libXinerama
+    libxinerama
   ]
   ++ lib.optionals cupsSupport [
     cups
diff --git a/pkgs/development/libraries/libagar/default.nix b/pkgs/development/libraries/libagar/default.nix
index 990d06a0e75d..8d5fb0023923 100644
--- a/pkgs/development/libraries/libagar/default.nix
+++ b/pkgs/development/libraries/libagar/default.nix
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
 
diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 179fffb1d9b4..d8cdbfa4e6b0 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -7,6 +7,7 @@
   libGL,
   libGLU,
   xorg,
+  libxinerama,
   libxext,
   libx11,
   pytestCheckHook,
@@ -77,7 +78,7 @@ buildPythonPackage rec {
               elif name == 'Xi':
                   path = '${xorg.libXi}/lib/libXi${ext}'
               elif name == 'Xinerama':
-                  path = '${xorg.libXinerama}/lib/libXinerama${ext}'
+                  path = '${libxinerama}/lib/libXinerama${ext}'
               elif name == 'Xrandr':
                   path = '${lib.getLib xorg.libXrandr}/lib/libXrandr${ext}'
               elif name == 'Xrender':
diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
index bffa6b713293..57039897438d 100644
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
   pytestCheckHook,
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace screeninfo/enumerators/xinerama.py \
       --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libx11}/lib/libX11.so")' \
-      --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libXinerama}/lib/libXinerama.so")'
+      --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libxinerama}/lib/libXinerama.so")'
     substituteInPlace screeninfo/enumerators/xrandr.py \
       --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libx11}/lib/libX11.so")' \
       --replace 'load_library("Xrandr")' 'ctypes.cdll.LoadLibrary("${libXrandr}/lib/libXrandr.so")'
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 9f98e73315ff..b0c024bf81b7 100644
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
index 420446bbf82e..dc6d7b4149c0 100644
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
index 45dfd044a6bf..5b772565e7d2 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -31,7 +31,7 @@
   libxext,
   libxfixes,
   libXi,
-  libXinerama,
+  libxinerama,
   libxkbcommon,
   libXrandr,
   libXrender,
@@ -500,7 +500,7 @@ let
           libxext
           libxfixes
           libXi
-          libXinerama
+          libxinerama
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
index dea907132170..a984c3fbfded 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -14,7 +14,7 @@
   libXtst,
   libXi,
   libXrandr,
-  libXinerama,
+  libxinerama,
 }:
 
 let
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     libXtst
     libXi
     libXrandr
-    libXinerama
+    libxinerama
     glibc
     libGL
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1678291a5083..c806137cbc82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7234,7 +7234,7 @@ with pkgs;
   };
 
   imlibsetroot = callPackage ../applications/graphics/imlibsetroot {
-    libXinerama = xorg.libXinerama;
+    libxinerama = libxinerama;
   };
 
   indicator-application-gtk2 =
diff --git a/pkgs/top-level/nim-overrides.nix b/pkgs/top-level/nim-overrides.nix
index dec82663f016..3f0c587162a8 100644
--- a/pkgs/top-level/nim-overrides.nix
+++ b/pkgs/top-level/nim-overrides.nix
@@ -9,7 +9,7 @@
   raylib,
   SDL2,
   tkrzw,
-  xorg,
+  libxinerama,
   libxft,
   libx11,
 }:
@@ -110,7 +110,7 @@
       buildInputs = buildInputs ++ [
         libx11
         libxft
-        xorg.libXinerama
+        libxinerama
       ];
     };
 
