From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] various: rename references from libXrandr to libxrandr
Date: Thu, 05 Feb 2026 21:16:13 +0000
Message-ID: <487427.patch.43cdce2c39d0@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/43cdce2c39d0343e6eb4b4c532a1c110c9e32b5e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../editors/android-studio-for-platform/common.nix        | 4 ++--
 pkgs/applications/editors/android-studio/common.nix       | 4 ++--
 pkgs/applications/editors/emacs/make-emacs.nix            | 4 ++--
 pkgs/applications/graphics/unigine-sanctuary/default.nix  | 4 ++--
 .../graphics/unigine-superposition/default.nix            | 6 +++---
 pkgs/applications/graphics/unigine-tropics/default.nix    | 4 ++--
 pkgs/applications/misc/avalonia-ilspy/default.nix         | 4 ++--
 pkgs/applications/misc/parsec/bin.nix                     | 4 ++--
 .../networking/instant-messengers/discord/linux.nix       | 4 ++--
 .../telegram/telegram-desktop/tg_owt.nix                  | 4 ++--
 .../applications/networking/remote/teamviewer/default.nix | 4 ++--
 pkgs/applications/office/softmaker/generic.nix            | 4 ++--
 pkgs/applications/science/electronics/eagle/eagle.nix     | 6 +++---
 pkgs/applications/version-management/p4v/linux.nix        | 4 ++--
 pkgs/applications/video/hyperion-ng/default.nix           | 4 ++--
 pkgs/applications/video/jellyfin-desktop/default.nix      | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                | 4 ++--
 pkgs/applications/video/mythtv/default.nix                | 4 ++--
 pkgs/applications/video/vdr/xineliboutput/default.nix     | 4 ++--
 pkgs/applications/virtualization/virtualbox/default.nix   | 4 ++--
 .../virtualization/virtualbox/guest-additions/builder.nix | 4 ++--
 pkgs/applications/window-managers/evilwm/default.nix      | 4 ++--
 pkgs/by-name/_1/_1password-gui/linux.nix                  | 4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix               | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                   | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                        | 4 ++--
 pkgs/by-name/ad/adlplug/package.nix                       | 4 ++--
 pkgs/by-name/ai/airshipper/package.nix                    | 8 ++++----
 pkgs/by-name/al/alvr/package.nix                          | 4 ++--
 pkgs/by-name/am/amdgpu_top/package.nix                    | 4 ++--
 pkgs/by-name/an/animeko/package.nix                       | 4 ++--
 pkgs/by-name/ap/apotris/package.nix                       | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                     | 4 ++--
 pkgs/by-name/ar/arrow/package.nix                         | 4 ++--
 pkgs/by-name/as/aseprite/package.nix                      | 4 ++--
 pkgs/by-name/av/avalonia/package.nix                      | 4 ++--
 pkgs/by-name/be/bepass/package.nix                        | 4 ++--
 pkgs/by-name/be/bespokesynth/package.nix                  | 6 +++---
 pkgs/by-name/be/bevelbar/package.nix                      | 4 ++--
 pkgs/by-name/bl/blendfarm/package.nix                     | 4 ++--
 pkgs/by-name/bl/blugon/package.nix                        | 4 ++--
 pkgs/by-name/bo/bonzomatic/package.nix                    | 4 ++--
 pkgs/by-name/bo/box2d/package.nix                         | 4 ++--
 pkgs/by-name/bo/box2d_2/package.nix                       | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                      | 4 ++--
 pkgs/by-name/ca/cardinal/package.nix                      | 4 ++--
 pkgs/by-name/ch/chipmunk/package.nix                      | 4 ++--
 pkgs/by-name/ch/chiptrack/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-centaur/package.nix                  | 4 ++--
 pkgs/by-name/ch/chow-kick/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                   | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix               | 4 ++--
 pkgs/by-name/cl/clightd/package.nix                       | 4 ++--
 pkgs/by-name/cl/clipqr/package.nix                        | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                     | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                       | 4 ++--
 pkgs/by-name/cw/cwm/package.nix                           | 4 ++--
 pkgs/by-name/da/daggerfall-unity/package.nix              | 4 ++--
 pkgs/by-name/da/darktile/package.nix                      | 4 ++--
 pkgs/by-name/de/delayarchitect/package.nix                | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                      | 4 ++--
 pkgs/by-name/de/dexed/package.nix                         | 4 ++--
 pkgs/by-name/di/diopser/package.nix                       | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix         | 4 ++--
 pkgs/by-name/do/dolphin-emu/package.nix                   | 4 ++--
 pkgs/by-name/do/dosbox-x/package.nix                      | 4 ++--
 pkgs/by-name/du/dunst/package.nix                         | 4 ++--
 pkgs/by-name/e1/e16/package.nix                           | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix                | 4 ++--
 pkgs/by-name/em/emulsion/package.nix                      | 4 ++--
 pkgs/by-name/en/ensemble-chorus/package.nix               | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                      | 4 ++--
 pkgs/by-name/fa/fastfetch/package.nix                     | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                        | 4 ++--
 pkgs/by-name/fi/filtr/package.nix                         | 4 ++--
 pkgs/by-name/fi/fire/package.nix                          | 4 ++--
 pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix  | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                       | 4 ++--
 pkgs/by-name/fo/fox/package.nix                           | 4 ++--
 pkgs/by-name/fo/fox_1_6/package.nix                       | 4 ++--
 pkgs/by-name/fo/foxotron/package.nix                      | 4 ++--
 pkgs/by-name/fr/freeglut/package.nix                      | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                       | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                         | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                          | 4 ++--
 pkgs/by-name/ga/gate12/package.nix                        | 4 ++--
 pkgs/by-name/gc/gcs/package.nix                           | 4 ++--
 pkgs/by-name/gi/giada/package.nix                         | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                     | 4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix              | 4 ++--
 pkgs/by-name/gl/glava/package.nix                         | 4 ++--
 pkgs/by-name/gl/glfw3/package.nix                         | 4 ++--
 pkgs/by-name/gl/glslviewer/package.nix                    | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                 | 4 ++--
 pkgs/by-name/go/gossip/package.nix                        | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix       | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix           | 4 ++--
 pkgs/by-name/gp/gpustat/package.nix                       | 4 ++--
 pkgs/by-name/gt/gtk2/package.nix                          | 4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                     | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                  | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                         | 4 ++--
 pkgs/by-name/hy/hyperspeedcube/package.nix                | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                         | 4 ++--
 pkgs/by-name/in/input-leap/package.nix                    | 4 ++--
 pkgs/by-name/in/intel-gpu-tools/package.nix               | 4 ++--
 pkgs/by-name/ka/katriawm/package.nix                      | 4 ++--
 pkgs/by-name/ke/keeweb/package.nix                        | 4 ++--
 pkgs/by-name/ke/keyguard/package.nix                      | 4 ++--
 pkgs/by-name/ke/keynav/package.nix                        | 4 ++--
 pkgs/by-name/ki/kitty/package.nix                         | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                      | 4 ++--
 pkgs/by-name/li/librearp-lv2/package.nix                  | 4 ++--
 pkgs/by-name/li/librearp/package.nix                      | 4 ++--
 pkgs/by-name/li/libvibrant/package.nix                    | 4 ++--
 pkgs/by-name/li/libxfce4windowing/package.nix             | 4 ++--
 pkgs/by-name/li/linux-wallpaperengine/package.nix         | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix          | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                        | 4 ++--
 pkgs/by-name/ls/lsp-plugins/package.nix                   | 4 ++--
 pkgs/by-name/lu/ludusavi/package.nix                      | 6 +++---
 pkgs/by-name/ma/maim/package.nix                          | 4 ++--
 pkgs/by-name/ma/master_me/package.nix                     | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                | 4 ++--
 pkgs/by-name/mi/midivisualizer/package.nix                | 4 ++--
 pkgs/by-name/mo/monado/package.nix                        | 4 ++--
 pkgs/by-name/mp/mpv-unwrapped/package.nix                 | 4 ++--
 pkgs/by-name/mu/mupdf/package.nix                         | 4 ++--
 pkgs/by-name/mu/muse-sounds-manager/package.nix           | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                        | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                      | 4 ++--
 pkgs/by-name/ne/neowall/package.nix                       | 4 ++--
 pkgs/by-name/ne/netsurf-browser/package.nix               | 4 ++--
 pkgs/by-name/no/noriskclient-launcher/package.nix         | 4 ++--
 pkgs/by-name/no/notion/package.nix                        | 4 ++--
 pkgs/by-name/oc/ocelot-desktop/package.nix                | 4 ++--
 pkgs/by-name/oc/oculante/package.nix                      | 4 ++--
 pkgs/by-name/od/odin2/package.nix                         | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                     | 4 ++--
 pkgs/by-name/oi/oilrush/package.nix                       | 6 +++---
 pkgs/by-name/op/open-vm-tools/package.nix                 | 4 ++--
 pkgs/by-name/op/openbox/package.nix                       | 4 ++--
 pkgs/by-name/op/openscenegraph/package.nix                | 4 ++--
 pkgs/by-name/op/opentabletdriver/package.nix              | 4 ++--
 pkgs/by-name/op/openxr-loader/package.nix                 | 4 ++--
 pkgs/by-name/ou/outfly/package.nix                        | 4 ++--
 pkgs/by-name/pc/pcsx2/package.nix                         | 4 ++--
 pkgs/by-name/pe/pekwm/package.nix                         | 4 ++--
 pkgs/by-name/pi/pixieditor/package.nix                    | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                      | 4 ++--
 pkgs/by-name/pl/pluginval/package.nix                     | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix               | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix              | 4 ++--
 pkgs/by-name/po/portablemc/package.nix                    | 4 ++--
 pkgs/by-name/po/postman/linux.nix                         | 4 ++--
 pkgs/by-name/pr/premid/package.nix                        | 4 ++--
 pkgs/by-name/pr/prismlauncher/package.nix                 | 4 ++--
 pkgs/by-name/pr/proteus/package.nix                       | 4 ++--
 pkgs/by-name/pu/punes/package.nix                         | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                        | 4 ++--
 pkgs/by-name/qu/quake3e/package.nix                       | 6 +++---
 pkgs/by-name/qu/quartz-wm/package.nix                     | 4 ++--
 pkgs/by-name/ra/radiance-vj/package.nix                   | 6 +++---
 pkgs/by-name/ra/ratpoison/package.nix                     | 4 ++--
 pkgs/by-name/re/reevr/package.nix                         | 4 ++--
 pkgs/by-name/re/remote-touchpad/package.nix               | 4 ++--
 pkgs/by-name/re/renoise/package.nix                       | 4 ++--
 pkgs/by-name/ri/rigsofrods-bin/package.nix                | 4 ++--
 pkgs/by-name/ri/rio/package.nix                           | 4 ++--
 pkgs/by-name/ri/ripplerx/package.nix                      | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                   | 4 ++--
 pkgs/by-name/ru/ruffle/package.nix                        | 4 ++--
 pkgs/by-name/ry/ryubing/package.nix                       | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                  | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                       | 4 ++--
 pkgs/by-name/sc/sct/package.nix                           | 4 ++--
 pkgs/by-name/sd/sdl3/package.nix                          | 4 ++--
 pkgs/by-name/se/segger-ozone/package.nix                  | 4 ++--
 pkgs/by-name/sf/sfml/package.nix                          | 4 ++--
 pkgs/by-name/sf/sfml_2/package.nix                        | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                        | 4 ++--
 pkgs/by-name/sh/shod/package.nix                          | 4 ++--
 pkgs/by-name/sh/show-midi/package.nix                     | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix            | 4 ++--
 pkgs/by-name/sl/slock/package.nix                         | 4 ++--
 pkgs/by-name/sm/smallwm/package.nix                       | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix               | 4 ++--
 pkgs/by-name/sn/snes9x/package.nix                        | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                 | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix               | 4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix              | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                  | 4 ++--
 pkgs/by-name/so/sonobus/package.nix                       | 4 ++--
 pkgs/by-name/so/sourcegit/package.nix                     | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix     | 4 ++--
 pkgs/by-name/sp/spectrwm/package.nix                      | 4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix                  | 6 +++---
 pkgs/by-name/sp/spice-autorandr/package.nix               | 4 ++--
 pkgs/by-name/sp/spice-vdagent/package.nix                 | 4 ++--
 pkgs/by-name/sp/spice/package.nix                         | 4 ++--
 pkgs/by-name/sr/srandrd/package.nix                       | 4 ++--
 pkgs/by-name/st/stochas/package.nix                       | 4 ++--
 pkgs/by-name/su/surge-XT/package.nix                      | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                       | 4 ++--
 pkgs/by-name/ta/tana/package.nix                          | 4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix                    | 4 ++--
 pkgs/by-name/ti/time12/package.nix                        | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                         | 4 ++--
 pkgs/by-name/tk/tkmm/package.nix                          | 4 ++--
 pkgs/by-name/to/todesk/package.nix                        | 4 ++--
 pkgs/by-name/to/tonelib-gfx/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-jam/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-metal/package.nix                 | 4 ++--
 pkgs/by-name/to/tonelib-noisereducer/package.nix          | 4 ++--
 pkgs/by-name/to/tonelib-zoom/package.nix                  | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                      | 4 ++--
 pkgs/by-name/tu/tunefish/package.nix                      | 4 ++--
 pkgs/by-name/uh/uhhyou-plugins-juce/package.nix           | 4 ++--
 pkgs/by-name/uh/uhhyou-plugins/package.nix                | 4 ++--
 pkgs/by-name/un/unigine-heaven/package.nix                | 4 ++--
 pkgs/by-name/un/unigine-valley/package.nix                | 4 ++--
 pkgs/by-name/up/upwork/package.nix                        | 4 ++--
 pkgs/by-name/va/vaporizer2/package.nix                    | 4 ++--
 pkgs/by-name/va/vatprism/package.nix                      | 4 ++--
 pkgs/by-name/ve/veloren/package.nix                       | 4 ++--
 pkgs/by-name/vi/vibrantlinux/package.nix                  | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                       | 4 ++--
 pkgs/by-name/vu/vulkan-extension-layer/package.nix        | 4 ++--
 pkgs/by-name/vu/vulkan-loader/package.nix                 | 4 ++--
 pkgs/by-name/vu/vulkan-tools-lunarg/package.nix           | 4 ++--
 pkgs/by-name/vu/vulkan-tools/package.nix                  | 4 ++--
 pkgs/by-name/vu/vulkan-validation-layers/package.nix      | 4 ++--
 pkgs/by-name/wa/waveterm/package.nix                      | 4 ++--
 pkgs/by-name/wa/wayst/package.nix                         | 4 ++--
 pkgs/by-name/wa/wayvr/package.nix                         | 4 ++--
 pkgs/by-name/we/webex/package.nix                         | 4 ++--
 pkgs/by-name/wi/windowchef/package.nix                    | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix                   | 4 ++--
 pkgs/by-name/wi/wivrn/package.nix                         | 4 ++--
 pkgs/by-name/wm/wmfs/package.nix                          | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                          | 4 ++--
 pkgs/by-name/xc/xcalib/package.nix                        | 4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix              | 4 ++--
 pkgs/by-name/xf/xfce4-screensaver/package.nix             | 4 ++--
 pkgs/by-name/xi/xiccd/package.nix                         | 4 ++--
 pkgs/by-name/xl/xlibinput-calibrator/package.nix          | 4 ++--
 pkgs/by-name/xp/xpointerbarrier/package.nix               | 4 ++--
 pkgs/by-name/xr/xrandr-invert-colors/package.nix          | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                  | 4 ++--
 pkgs/by-name/xs/xsct/package.nix                          | 4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix                   | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                          | 4 ++--
 pkgs/by-name/ye/yeahconsole/package.nix                   | 4 ++--
 pkgs/by-name/ys/ysfx/package.nix                          | 4 ++--
 pkgs/by-name/zl/zlcompressor/package.nix                  | 4 ++--
 pkgs/by-name/zl/zlequalizer/package.nix                   | 4 ++--
 pkgs/by-name/zl/zlsplitter/package.nix                    | 4 ++--
 pkgs/development/compilers/fbc/default.nix                | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix            | 4 ++--
 pkgs/development/libraries/irrlicht/default.nix           | 4 ++--
 pkgs/development/libraries/libopenshot-audio/default.nix  | 4 ++--
 pkgs/development/libraries/ogre/default.nix               | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix   | 4 ++--
 .../libraries/qt-6/modules/qtmultimedia/default.nix       | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix        | 4 ++--
 pkgs/development/ocaml-modules/raylib/default.nix         | 4 ++--
 pkgs/development/python-modules/screeninfo/default.nix    | 4 ++--
 pkgs/development/tools/godot/3/default.nix                | 4 ++--
 pkgs/development/tools/godot/common.nix                   | 6 +++---
 .../web/playwright/chromium-headless-shell.nix            | 4 ++--
 pkgs/os-specific/linux/nvidia-x11/settings.nix            | 8 ++++----
 .../linux/xp-pen-drivers/deco-01-v2/default.nix           | 4 ++--
 pkgs/tools/graphics/mangohud/default.nix                  | 4 ++--
 pkgs/tools/misc/radeon-profile/default.nix                | 4 ++--
 276 files changed, 565 insertions(+), 565 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 7f3ad097458a..874f5ed057b5 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -28,7 +28,7 @@
   libx11,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   makeFontsConf,
@@ -114,7 +114,7 @@ let
             libx11
 
             # Support multiple monitors
-            libXrandr
+            libxrandr
 
             # For GTKLookAndFeel
             gtk2
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index b9daa251a760..eb935ef4263f 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -50,7 +50,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   makeWrapper,
@@ -159,7 +159,7 @@ let
             zlib
             pkgsi686Linux.zlib
             # Support multiple monitors
-            libXrandr
+            libxrandr
 
             # For Android emulator
             alsa-lib
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 2b640c990e1a..431a30956430 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -35,7 +35,7 @@
   libxft,
   libxi,
   libxpm,
-  libXrandr,
+  libxrandr,
   libgccjit,
   libjpeg,
   libotf,
@@ -337,7 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
     giflib
     libxaw
     libxpm
-    libXrandr
+    libxrandr
     libjpeg
     libpng
     librsvg
diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
index dac154938d79..503cbdd28cfa 100644
--- a/pkgs/applications/graphics/unigine-sanctuary/default.nix
+++ b/pkgs/applications/graphics/unigine-sanctuary/default.nix
@@ -6,7 +6,7 @@
   autoPatchelfHook,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libglvnd,
   openal,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     stdenv.cc.cc
     libx11
     libxext
-    libXrandr
+    libxrandr
     libxinerama
   ];
 
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 3068ad58f321..416aca4a0051 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -13,7 +13,7 @@
   libxi,
   libglvnd,
   libxext,
-  libXrandr,
+  libxrandr,
   mailspring,
   libx11,
   libice,
@@ -58,7 +58,7 @@ let
       libxi
       libglvnd
       libxext
-      libXrandr
+      libxrandr
       mailspring
       libx11
       libice
@@ -115,7 +115,7 @@ buildFHSEnv {
     libxi
     libglvnd
     libxext
-    libXrandr
+    libxrandr
     mailspring
     libx11
     libice
diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
index 562f1161e64f..67cea522ae00 100644
--- a/pkgs/applications/graphics/unigine-tropics/default.nix
+++ b/pkgs/applications/graphics/unigine-tropics/default.nix
@@ -6,7 +6,7 @@
   autoPatchelfHook,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libglvnd,
   openal,
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
     stdenv.cc.cc
     libx11
     libxext
-    libXrandr
+    libxrandr
     libxinerama
   ];
 
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 1073707ae782..41b393f3ee84 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -10,7 +10,7 @@
   libxi,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   fontconfig,
   glew,
   makeDesktopItem,
@@ -65,7 +65,7 @@ buildDotnetModule rec {
     libxi
     libxcursor
     libxext
-    libXrandr
+    libxrandr
     fontconfig
     glew
   ];
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index b08b5a0e421e..c483c5bb6488 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
   libxfixes,
   libpulseaudio,
   libva,
@@ -61,7 +61,7 @@ stdenvNoCC.mkDerivation {
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libxfixes
     vulkan-loader
   ];
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index c34aed69453d..e3cd25404ff3 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -40,7 +40,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libxcb,
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxext
       libxfixes
       libxi
-      libXrandr
+      libxrandr
       libXrender
       libXtst
       nspr
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index c2ae9e02c3a2..be38fc6743cb 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -19,7 +19,7 @@
   libxdamage,
   libxext,
   libXrender,
-  libXrandr,
+  libxrandr,
   libxi,
   glib,
   abseil-cpp,
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
     libxdamage
     libxext
     libXrender
-    libXrandr
+    libxrandr
     libxi
     glib
     pipewire
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 6b773f1a9124..a9956065324b 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -8,7 +8,7 @@
   dbus,
   getconf,
   glibc,
-  libXrandr,
+  libxrandr,
   libx11,
   libxext,
   libxdamage,
@@ -126,7 +126,7 @@ stdenv.mkDerivation rec {
     }"
     "--prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath [
-        libXrandr
+        libxrandr
         libx11
         libxext
         libxdamage
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index b9b02b685eab..cbcfabac5411 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -14,7 +14,7 @@
   libx11,
   libxext,
   libxmu,
-  libXrandr,
+  libxrandr,
   libXrender,
 
   # For fixing up execution of /bin/ls, which is necessary for
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libxmu
-    libXrandr
+    libxrandr
     libXrender
     (lib.getLib stdenv.cc.cc)
   ];
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index f81b8d531f50..b751edb31f24 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -5,7 +5,7 @@
   wrapQtAppsHook,
   makeDesktopItem,
   libXrender,
-  libXrandr,
+  libxrandr,
   libxcursor,
   libx11,
   libxext,
@@ -28,7 +28,7 @@
 let
   libPath = lib.makeLibraryPath [
     libXrender
-    libXrandr
+    libxrandr
     libxcursor
     libx11
     libxext
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libXrender
-    libXrandr
+    libxrandr
     libxcursor
     libx11
     libxext
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index f42b6873acb8..5458f07262c7 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -11,7 +11,7 @@
   libxdamage,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libinput,
@@ -53,7 +53,7 @@ let
       libxdamage
       libxext
       libxi
-      libXrandr
+      libxrandr
       libXrender
       libXtst
       libinput
diff --git a/pkgs/applications/video/hyperion-ng/default.nix b/pkgs/applications/video/hyperion-ng/default.nix
index 0f3a8b0fce0e..618d690d7609 100644
--- a/pkgs/applications/video/hyperion-ng/default.nix
+++ b/pkgs/applications/video/hyperion-ng/default.nix
@@ -16,7 +16,7 @@
   libusb1,
   libx11,
   libxcb,
-  libXrandr,
+  libxrandr,
   python3,
   qtbase,
   qtserialport,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libusb1
     libx11
     libxcb
-    libXrandr
+    libxrandr
     flatbuffers
     protobuf
     mbedtls
diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
index 8c69b74ca47a..12ac1682972f 100644
--- a/pkgs/applications/video/jellyfin-desktop/default.nix
+++ b/pkgs/applications/video/jellyfin-desktop/default.nix
@@ -14,7 +14,7 @@
   mpvqt,
   libcec,
   SDL2,
-  libXrandr,
+  libxrandr,
   cacert,
   nix-update-script,
 }:
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     SDL2
 
     # frame rate switching
-    libXrandr
+    libxrandr
     cacert
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) mpvqt;
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 5c1272bc61ab..a26ab310d81a 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -98,7 +98,7 @@
   libxmu,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxfixes,
   xdpyinfo,
@@ -357,7 +357,7 @@ stdenv.mkDerivation (
       libxext.dev
       libxdmcp
       libxinerama
-      libXrandr.dev
+      libxrandr.dev
       libXtst
       libxfixes
     ]
diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index ab09b22e09c6..60e2d05ecbd9 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -21,7 +21,7 @@
   lzo,
   libx11,
   libXv,
-  libXrandr,
+  libxrandr,
   libXvMC,
   libxinerama,
   libXxf86vm,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     fftwSinglePrec
     libx11
     libXv
-    libXrandr
+    libxrandr
     libXvMC
     libxmu
     libxinerama
diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
index 27fb4e4b87e7..7f01ec1d1cb2 100644
--- a/pkgs/applications/video/vdr/xineliboutput/default.nix
+++ b/pkgs/applications/video/vdr/xineliboutput/default.nix
@@ -13,7 +13,7 @@
   libx11,
   libxext,
   libXrender,
-  libXrandr,
+  libxrandr,
   ffmpeg,
   avahi,
   wayland,
@@ -72,7 +72,7 @@ let
       libGLU
       libvdpau
       libxext
-      libXrandr
+      libxrandr
       libXrender
       libx11
       vdr
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index e4dd7f15a574..49d1f1cae540 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -23,7 +23,7 @@
   libpng,
   glib,
   lvm2,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libopus,
   libtpms,
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeself
     perl
     libxmu
-    libXrandr
+    libxrandr
     libpng
     libopus
     libtpms
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index 54cd5c0c4925..39b79420732b 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libxmu,
   glib,
-  libXrandr,
+  libxrandr,
   dbus,
   xz,
   pkg-config,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     pam
     libxmu
-    libXrandr
+    libxrandr
   ];
 
   KERN_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index 58e414b278a5..af755318ab89 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libXrender,
   xorgproto,
   patches ? [ ],
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXrandr
+    libxrandr
     libXrender
     xorgproto
   ];
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index 919c5b50c172..c2b1b4526021 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -23,7 +23,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXrandr,
+  libxrandr,
   libdrm,
   libxcb,
   libxkbcommon,
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
           libxdamage
           libxext
           libxfixes
-          libXrandr
+          libxrandr
           libdrm
           libxcb
           libxkbcommon
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 95b03166aaf4..86764f27de21 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -15,7 +15,7 @@
   libxfixes,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libglvnd,
   libpulseaudio,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     libxfixes
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libglvnd
     libpulseaudio
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index 7af90227fa5a..d64b9787f940 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -15,7 +15,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libglvnd,
   writableTmpDirAsHomeHook,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libglvnd
   ];
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index 5231fb8b8643..bdb5e6585fbd 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   go-licenses,
   pkg-config,
@@ -42,7 +42,7 @@ buildGoModule rec {
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXxf86vm
   ];
 
diff --git a/pkgs/by-name/ad/adlplug/package.nix b/pkgs/by-name/ad/adlplug/package.nix
index 4e43cdbe651d..041939ce0505 100644
--- a/pkgs/by-name/ad/adlplug/package.nix
+++ b/pkgs/by-name/ad/adlplug/package.nix
@@ -10,7 +10,7 @@
   alsa-lib,
   freetype,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -96,7 +96,7 @@ stdenv.mkDerivation {
     alsa-lib
     freetype
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libxcursor
diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 72a9be72bd28..3e21da8fefb4 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -9,7 +9,7 @@
   wayland-protocols,
   libxkbcommon,
   libx11,
-  libXrandr,
+  libxrandr,
   libxi,
   libxcursor,
   udev,
@@ -38,7 +38,7 @@ let
         libxcb
         libx11
         libxcursor
-        libXrandr
+        libxrandr
         libxi
         vulkan-loader
         libGL
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage {
     wayland-protocols
     libxkbcommon
     libx11
-    libXrandr
+    libxrandr
     libxi
     libxcursor
   ];
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage {
         freetype
         libxkbcommon
         libx11
-        libXrandr
+        libxrandr
         libxi
         libxcursor
       ];
diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index ad2947e704ca..e575afc2406c 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -17,7 +17,7 @@
   lame,
   libx11,
   libxi,
-  libXrandr,
+  libxrandr,
   libxcursor,
   libdrm,
   libglvnd,
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libdrm
     libglvnd
     libogg
diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index a8195f9d5f68..2c406b571010 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -8,7 +8,7 @@
   wayland,
   wayland-protocols,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   libxi,
   libxcursor,
   nix-update-script,
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
     wayland
     wayland-protocols
     libxkbcommon
-    libXrandr
+    libxrandr
     libxi
     libxcursor
   ];
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index b81ad2ddb79d..b8c7d0ee2217 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -8,7 +8,7 @@
   jetbrains, # Requird by upstream due to JCEF dependency
   fontconfig,
   libxinerama,
-  libXrandr,
+  libxrandr,
   file,
   gtk3,
   glib,
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libxinerama
-    libXrandr
+    libxrandr
     file
     shine
     libmpeg2
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 7f354504d549..9e4f44718e22 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -15,7 +15,7 @@
   SDL2,
   SDL2_mixer,
   libopenmpt,
-  libXrandr,
+  libxrandr,
   libxext,
   libxfixes,
   libxcursor,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_mixer
     libopenmpt
     SDL2
-    libXrandr
+    libxrandr
     libxext
     libxfixes
     libxcursor
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 1b2aa4c60e2b..d99e64d436ec 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -5,7 +5,7 @@
   unzip,
   libx11,
   libXxf86vm,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libXrender,
   libxext,
@@ -138,7 +138,7 @@ stdenv.mkDerivation rec {
     libpng
     libx11
     libXxf86vm
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libXrender
diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
index 9ba0a442876c..bd9bb6f4b52f 100644
--- a/pkgs/by-name/ar/arrow/package.nix
+++ b/pkgs/by-name/ar/arrow/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   udev,
   vulkan-loader,
   autoPatchelfHook,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxi
-    libXrandr
+    libxrandr
     udev
     vulkan-loader
   ];
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index fb394063e7cc..02c573cfa6c4 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -23,7 +23,7 @@
   libxi,
   libXxf86vm,
   libxcb,
-  libXrandr,
+  libxrandr,
   ninja,
   pcre2,
   pixman,
@@ -93,7 +93,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxi
     libXxf86vm
     libxcb
-    libXrandr
+    libxrandr
     pcre2
     pixman
     skia-aseprite
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 8949a7100b2d..a9f0d6f49df6 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   liberation_ttf,
   makeFontsConf,
   nodejs,
@@ -86,7 +86,7 @@ stdenvNoCC.mkDerivation (
           --replace-fail '"libSM.so.6"' '"${lib.getLib libsm}/lib/libSM.so.6"'
         substituteInPlace src/Avalonia.X11/XLib.cs \
           --replace-fail '"libX11.so.6"' '"${lib.getLib libx11}/lib/libX11.so.6"' \
-          --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
+          --replace-fail '"libXrandr.so.2"' '"${lib.getLib libxrandr}/lib/libXrandr.so.2"' \
           --replace-fail '"libXext.so.6"' '"${lib.getLib libxext}/lib/libXext.so.6"' \
           --replace-fail '"libXi.so.6"' '"${lib.getLib libxi}/lib/libXi.so.6"' \
           --replace-fail '"libXcursor.so.1"' '"${lib.getLib libxcursor}/lib/libXcursor.so.1"'
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index 53c4e136aa97..149073b69ac2 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -7,7 +7,7 @@
   glfw,
   libxft,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libxinerama,
   xinput,
   libxi,
@@ -35,7 +35,7 @@ buildGoModule rec {
     glfw
     libxft
     libxcursor
-    libXrandr
+    libxrandr
     libxinerama
     libxi
     xinput
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index 56be533f2d86..04f06353f658 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -14,7 +14,7 @@
   jsoncpp,
   libusb1,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # List obtained from https://github.com/BespokeSynth/BespokeSynth/blob/main/azure-pipelines.yml
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libxcursor
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${
     lib.makeLibraryPath [
       libx11
-      libXrandr
+      libxrandr
       libxinerama
       libxext
       libxcursor
diff --git a/pkgs/by-name/be/bevelbar/package.nix b/pkgs/by-name/be/bevelbar/package.nix
index f74f9c09d6f4..c094c2794fc9 100644
--- a/pkgs/by-name/be/bevelbar/package.nix
+++ b/pkgs/by-name/be/bevelbar/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxft,
-  libXrandr,
+  libxrandr,
   gitUpdater,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXrandr
+    libxrandr
   ];
 
   makeFlags = [ "prefix=$(out)" ];
diff --git a/pkgs/by-name/bl/blendfarm/package.nix b/pkgs/by-name/bl/blendfarm/package.nix
index 28333e1f2cac..eb6e32c15ed1 100644
--- a/pkgs/by-name/bl/blendfarm/package.nix
+++ b/pkgs/by-name/bl/blendfarm/package.nix
@@ -12,7 +12,7 @@
   darwin,
   fontconfig,
   libgdiplus,
-  libXrandr,
+  libxrandr,
   glib,
   writeShellScriptBin,
   blender,
@@ -89,7 +89,7 @@ buildDotnetModule rec {
     pcre
     libgdiplus
     glib
-    libXrandr
+    libxrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ blender ];
 
diff --git a/pkgs/by-name/bl/blugon/package.nix b/pkgs/by-name/bl/blugon/package.nix
index 887c25f62471..0ab73abaebc2 100644
--- a/pkgs/by-name/bl/blugon/package.nix
+++ b/pkgs/by-name/bl/blugon/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   python3,
   libx11,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     python3
     libx11
-    libXrandr
+    libxrandr
   ];
 
   # Remove at next release
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index 3e7a6e7e39dc..a83bf2932f19 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -9,7 +9,7 @@
   mesa_glu,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   xinput,
   libxi,
   libxext,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     mesa_glu
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     xinput
     libxi
     libxext
diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index c44160067b15..881f29239669 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -17,7 +17,7 @@
   libxcursor,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libglut,
   xorgproto,
 
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libglut
     xorgproto
   ];
diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
index 0e5c2c3436fa..59b0d1d50408 100644
--- a/pkgs/by-name/bo/box2d_2/package.nix
+++ b/pkgs/by-name/bo/box2d_2/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libglut,
   xorgproto,
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libglut
     xorgproto
   ];
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 1129cf8fa353..607871558764 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -29,7 +29,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libdrm,
@@ -120,7 +120,7 @@ let
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libxshmfence
     libXtst
diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index 6810f9535943..7ac3155a6047 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   libarchive,
   libjack2,
   liblo,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXrandr
+    libxrandr
     libarchive
     liblo
     libsamplerate
diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix
index a0803dee80c7..07b6c31b2040 100644
--- a/pkgs/by-name/ch/chipmunk/package.nix
+++ b/pkgs/by-name/ch/chipmunk/package.nix
@@ -13,7 +13,7 @@
   libxi,
   libxmu,
   fetchpatch,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libxi
     libxmu
-    libXrandr
+    libxrandr
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/ch/chiptrack/package.nix b/pkgs/by-name/ch/chiptrack/package.nix
index ea7fcde1de84..33bf51c5b814 100644
--- a/pkgs/by-name/ch/chiptrack/package.nix
+++ b/pkgs/by-name/ch/chiptrack/package.nix
@@ -22,7 +22,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   makeWrapper,
   ninja,
   pkg-config,
@@ -117,7 +117,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
             libx11
             libxcursor
             libxext
-            libXrandr
+            libxrandr
             libxi
             wayland
           ]
diff --git a/pkgs/by-name/ch/chow-centaur/package.nix b/pkgs/by-name/ch/chow-centaur/package.nix
index 3ede88216279..fdba91e2e5af 100644
--- a/pkgs/by-name/ch/chow-centaur/package.nix
+++ b/pkgs/by-name/ch/chow-centaur/package.nix
@@ -9,7 +9,7 @@
   libxcb-cursor,
   libxcb-keysyms,
   libxcb-util,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   alsa-lib,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-cursor
     libxcb-keysyms
     libxcb-util
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     alsa-lib
diff --git a/pkgs/by-name/ch/chow-kick/package.nix b/pkgs/by-name/ch/chow-kick/package.nix
index 9ef35ceb7d71..729e7f93c03e 100644
--- a/pkgs/by-name/ch/chow-kick/package.nix
+++ b/pkgs/by-name/ch/chow-kick/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libjack2,
   libxkbcommon,
   lv2,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libjack2
     libxkbcommon
     lv2
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index 0afc3e450f85..b1250eb64284 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -16,7 +16,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libdatrie,
   libjack2,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     libdatrie
     libjack2
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index 1fb2c5ba8a43..ffed1b1c1551 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -15,7 +15,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libdatrie,
   libjack2,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     libdatrie
     libjack2
diff --git a/pkgs/by-name/cl/clightd/package.nix b/pkgs/by-name/cl/clightd/package.nix
index 5d3d627a2ed7..c5f7223b9a32 100644
--- a/pkgs/by-name/cl/clightd/package.nix
+++ b/pkgs/by-name/cl/clightd/package.nix
@@ -21,7 +21,7 @@
   libxext,
   enableGamma ? true,
   libdrm,
-  libXrandr,
+  libxrandr,
   libiio,
   wayland,
   enableScreen ? true,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableDdc [ ddcutil ]
   ++ lib.optionals enableDpms [ libxext ]
-  ++ lib.optionals enableGamma [ libXrandr ]
+  ++ lib.optionals enableGamma [ libxrandr ]
   ++ lib.optionals (enableDpms || enableGamma || enableScreen) [
     libdrm
     wayland
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index ede717885203..2c2a1f74465d 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   makeDesktopItem,
   libgbm,
@@ -42,7 +42,7 @@ buildGoModule rec {
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXxf86vm
     libgbm
   ];
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 425be8cb30fb..01a0accefebb 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -13,7 +13,7 @@
   libxi,
   libxinerama,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   libXScrnSaver,
   libXxf86vm,
   udev,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxkbcommon
-    libXrandr
+    libxrandr
     libXScrnSaver
     libXxf86vm
     udev
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index 7bf553240226..f0675031b854 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/cw/cwm/package.nix b/pkgs/by-name/cw/cwm/package.nix
index 91afef136820..588fe324b6fa 100644
--- a/pkgs/by-name/cw/cwm/package.nix
+++ b/pkgs/by-name/cw/cwm/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libxft,
   bison,
   pkg-config,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxinerama
-    libXrandr
+    libxrandr
     libxft
   ];
 
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 0a08294e8c87..02b8b2dd8631 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libpulseaudio,
   libudev0-shim,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXxf86vm
     libpulseaudio
     libudev0-shim
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index eb03224df9eb..a76904425ec9 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -4,7 +4,7 @@
   pkg-config,
   libx11,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxi,
   libxext,
@@ -32,7 +32,7 @@ buildGoModule rec {
   buildInputs = [
     libx11
     libxcursor
-    libXrandr
+    libxrandr
     libxinerama
     libxi
     libxext
diff --git a/pkgs/by-name/de/delayarchitect/package.nix b/pkgs/by-name/de/delayarchitect/package.nix
index 1f90cdb3fcf4..0646e77ffd3a 100644
--- a/pkgs/by-name/de/delayarchitect/package.nix
+++ b/pkgs/by-name/de/delayarchitect/package.nix
@@ -5,7 +5,7 @@
   libGL,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   freetype,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     libGL
     libx11
     libxext
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     freetype
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index ac6fad358838..fb163dbfc246 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -13,7 +13,7 @@
   libXtst,
   libxinerama,
   libxi,
-  libXrandr,
+  libxrandr,
   libxkbcommon,
   pugixml,
   python3,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbfile
     libxinerama
     libxi
-    libXrandr
+    libxrandr
     libXtst
     libxkbcommon
     pugixml
diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
index 3a7c4b631df0..4d645d779f1f 100644
--- a/pkgs/by-name/de/dexed/package.nix
+++ b/pkgs/by-name/de/dexed/package.nix
@@ -6,7 +6,7 @@
   cmake,
   pkg-config,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     freetype
     alsa-lib
     libjack2
diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
index 85247edc0075..e0c5342b1fdf 100644
--- a/pkgs/by-name/di/diopser/package.nix
+++ b/pkgs/by-name/di/diopser/package.nix
@@ -9,7 +9,7 @@
   alsa-lib,
   freetype,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     alsa-lib
     freetype
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libxcursor
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index fd761c5c4b46..5f8e8f2bed53 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -20,7 +20,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libao,
   libpthread-stubs,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXxf86vm
     libao
     libpthread-stubs
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index db018ac33d34..b23dab82c6a7 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -41,7 +41,7 @@
   bluez,
   libGL,
   libxext,
-  libXrandr,
+  libxrandr,
   libevdev,
   udev,
   vulkan-loader,
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     bluez
     libGL
     libxext
-    libXrandr
+    libxrandr
     libevdev
     # FIXME: Vendored version is newer than mgba's stable release, remove the comment on next mgba's version
     #mgba # Derivation doesn't support Darwin
diff --git a/pkgs/by-name/do/dosbox-x/package.nix b/pkgs/by-name/do/dosbox-x/package.nix
index a97bf0f71987..402e0f6b927c 100644
--- a/pkgs/by-name/do/dosbox-x/package.nix
+++ b/pkgs/by-name/do/dosbox-x/package.nix
@@ -13,7 +13,7 @@
   libpng,
   libslirp,
   libxkbfile,
-  libXrandr,
+  libxrandr,
   makeWrapper,
   ncurses,
   pkg-config,
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libxkbfile
-    libXrandr
+    libxrandr
   ];
 
   # Tests for SDL_net.h for modem & IPX support, not automatically picked up due to being in SDL2 subdirectory
diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index c59c8a10f0be..51940feb0a8c 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -7,7 +7,7 @@
   which,
   perl,
   jq,
-  libXrandr,
+  libxrandr,
   coreutils,
   cairo,
   dbus,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXScrnSaver
     libxinerama
     xorgproto
-    libXrandr
+    libxrandr
   ]
   ++ lib.optionals withWayland [
     wayland
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index eb6e46ce7523..de0b127bc0aa 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -12,7 +12,7 @@
   libxfixes,
   libxft,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libpulseaudio,
   libsndfile,
   pango,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxft
     libxinerama
-    libXrandr
+    libxrandr
     libpulseaudio
     libsndfile
     pango
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index b842b2ba0e50..40d7fb641e48 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -25,7 +25,7 @@
   libxi,
   libxinerama,
   libxmp,
-  libXrandr,
+  libxrandr,
   libXScrnSaver,
   libXxf86vm,
   mpg123,
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXScrnSaver
     libXxf86vm
     libdecor
diff --git a/pkgs/by-name/em/emulsion/package.nix b/pkgs/by-name/em/emulsion/package.nix
index d1283a16c706..862c1e65ba1c 100644
--- a/pkgs/by-name/em/emulsion/package.nix
+++ b/pkgs/by-name/em/emulsion/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libxcb,
   libxkbcommon,
@@ -23,7 +23,7 @@ let
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libXxf86vm
     libxcb
   ]
diff --git a/pkgs/by-name/en/ensemble-chorus/package.nix b/pkgs/by-name/en/ensemble-chorus/package.nix
index 8eac7cd9414d..a8569d929ca4 100644
--- a/pkgs/by-name/en/ensemble-chorus/package.nix
+++ b/pkgs/by-name/en/ensemble-chorus/package.nix
@@ -5,7 +5,7 @@
   fltk,
   alsa-lib,
   freetype,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   lv2,
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     fltk
     alsa-lib
     freetype
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     lv2
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 83b4f5d3de25..5e837a84b1e7 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libpulseaudio,
   libxkbcommon,
   makeDesktopItem,
@@ -249,7 +249,7 @@ let
         libxext
         libxi
         libxinerama
-        libXrandr
+        libxrandr
         libpulseaudio
         libxkbcommon
         wayland
diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 60f149c76b01..4aa7b79b04e7 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -11,7 +11,7 @@
   glib,
   hwdata,
   imagemagick,
-  libXrandr,
+  libxrandr,
   libdrm,
   libelf,
   libglvnd,
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
         ++ lib.optionals x11Support [
           # At least one of them sould be present in X11 sessions for better display detection and faster WM detection.
           # The *randr ones provide multi monitor support The libxcb* ones usually have better performance.
-          libXrandr
+          libxrandr
           libxcb
           # Required by libxcb messages
           libxau
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index a8a218bdf710..7268f19e7c14 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -28,7 +28,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libappindicator-gtk3,
@@ -103,7 +103,7 @@ let
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     libappindicator-gtk3
diff --git a/pkgs/by-name/fi/filtr/package.nix b/pkgs/by-name/fi/filtr/package.nix
index 813dc8f577ff..6fb9cf503e54 100644
--- a/pkgs/by-name/fi/filtr/package.nix
+++ b/pkgs/by-name/fi/filtr/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   writableTmpDirAsHomeHook,
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index e1a5f6e3e2f7..8891d587c8f7 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -10,7 +10,7 @@
   fontconfig,
   pkg-config,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -70,7 +70,7 @@ let
 
   x11Libs = [
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libxcursor
diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
index 5bf8234c757a..858d1f0907d7 100644
--- a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
+++ b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
@@ -22,7 +22,7 @@
   libGL,
   libx11,
   libxinerama,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation {
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libx11
       libxinerama
-      libXrandr
+      libxrandr
       libGLU
       libGL
     ]
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 6f8064b2e356..d4c8c00b6257 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -8,7 +8,7 @@
   libxext,
   libxft,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXrender,
   xorgproto,
   libxinerama,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxext
     libxft
     libxpm
-    libXrandr
+    libxrandr
     libXrender
     xorgproto
     libxinerama
diff --git a/pkgs/by-name/fo/fox/package.nix b/pkgs/by-name/fo/fox/package.nix
index cea2091dda0c..a9ede51b9e9d 100644
--- a/pkgs/by-name/fo/fox/package.nix
+++ b/pkgs/by-name/fo/fox/package.nix
@@ -10,7 +10,7 @@
   mesa_glu,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   libxft,
   cups,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     mesa_glu
     libxcursor
     libxext
-    libXrandr
+    libxrandr
     libxft
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/fo/fox_1_6/package.nix b/pkgs/by-name/fo/fox_1_6/package.nix
index 4c896632c7cf..626ee91ebf53 100644
--- a/pkgs/by-name/fo/fox_1_6/package.nix
+++ b/pkgs/by-name/fo/fox_1_6/package.nix
@@ -8,7 +8,7 @@
   zlib,
   bzip2,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libGLU,
   libGL,
   libxext,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     zlib
     bzip2
     libxcursor
-    libXrandr
+    libxrandr
     libxext
     libxft
     libGLU
diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index a333e9214ca8..3a9af09b7f09 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
   zlib,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   libxi,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     libxi
diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 3a29fcf0a770..ed7a2faa8bb1 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -5,7 +5,7 @@
   libice,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libGLX,
   libGLU,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libxext
     libxi
-    libXrandr
+    libxrandr
     libXxf86vm
     libGLU
   ];
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 64e59122d0cb..8eb4efaf2b8e 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -26,7 +26,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libXv,
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     libXv
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 54e2ad4fc34a..2b7b30d8aaae 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libxinerama,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXt,
   libevent,
   libintl,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxpm
-    libXrandr
+    libxrandr
     libXt
     libevent
     libintl
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index 8d1382cdd1ea..d9614c7d069f 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -8,7 +8,7 @@
   libxcursor,
   libxinerama,
   libxi,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   pkg-config,
 }:
@@ -36,7 +36,7 @@ buildGoModule rec {
     libxcursor
     libxinerama
     libxi
-    libXrandr
+    libxrandr
     libXxf86vm
   ];
 
diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
index f95cde61fd86..7969c53ac3a4 100644
--- a/pkgs/by-name/ga/gate12/package.nix
+++ b/pkgs/by-name/ga/gate12/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   writableTmpDirAsHomeHook,
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 8eab1bae048d..a36be59315a1 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxi,
   libXxf86vm,
@@ -44,7 +44,7 @@ buildGoModule rec {
     libGL
     libx11
     libxcursor
-    libXrandr
+    libxrandr
     libxinerama
     libxi
     libXxf86vm
diff --git a/pkgs/by-name/gi/giada/package.nix b/pkgs/by-name/gi/giada/package.nix
index 5162dfaafe66..8f9e3f2db030 100644
--- a/pkgs/by-name/gi/giada/package.nix
+++ b/pkgs/by-name/gi/giada/package.nix
@@ -15,7 +15,7 @@
   alsa-lib,
   libpulseaudio,
   libxpm,
-  libXrandr,
+  libxrandr,
   flac,
   libogg,
   libvorbis,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     jack2
     libGL
     libxpm
-    libXrandr
+    libxrandr
     libogg
     libopus
     libpulseaudio
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index bb156277a1e9..c986ca568e08 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -34,7 +34,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libdrm,
@@ -127,7 +127,7 @@ let
       gdk-pixbuf
       dbus
       libxdamage
-      libXrandr
+      libxrandr
       atk
       pango
       cairo
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index f7410c68d020..9352949c04ea 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -15,7 +15,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libxkbcommon,
   libgit2,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxcursor
         libxext
         libxi
-        libXrandr
+        libxrandr
         libXrender
         libxkbcommon
         libglvnd
diff --git a/pkgs/by-name/gl/glava/package.nix b/pkgs/by-name/gl/glava/package.nix
index 77f1669dac6d..3aff0af60f45 100644
--- a/pkgs/by-name/gl/glava/package.nix
+++ b/pkgs/by-name/gl/glava/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxext,
   python3,
-  libXrandr,
+  libxrandr,
   libXrender,
   libpulseaudio,
   libxcomposite,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXrandr
+    libxrandr
     libXrender
     libpulseaudio
     libxcomposite
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index 48b7022b3993..b71099779d0e 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libGL,
   vulkan-loader,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   libx11,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     wayland-protocols
     libxkbcommon
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     libxi
diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index a023db74d3af..1ee1a89b8b1e 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   libxi,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     libxi
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index da0a7e45e3a7..76de89cec4f0 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -34,7 +34,7 @@
   libxfixes,
   libxi,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXScrnSaver,
   libxshmfence,
@@ -144,7 +144,7 @@ let
     libxfixes
     libxi
     libxkbcommon
-    libXrandr
+    libxrandr
     libXrender
     libXScrnSaver
     libxshmfence
diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index b4be0164798c..e6fca7f05e49 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -21,7 +21,7 @@
   libxcb,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage rec {
     libxcb
     libxcursor
     libxi
-    libXrandr
+    libxrandr
   ];
 
   # Tests rely on local files, so disable them. (I'm too lazy to patch it.)
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index 80c24e7171a0..2b43dcf66328 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -15,7 +15,7 @@
   gpu-screen-recorder,
   libglvnd,
   libx11,
-  libXrandr,
+  libxrandr,
   wayland,
   wrapGAppsHook3,
   wrapperDir ? "/run/wrappers/bin",
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
     libdrm
     libx11
-    libXrandr
+    libxrandr
     wayland
   ];
 
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 0905a25f65ea..efc7ff91bd6d 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -20,7 +20,7 @@
   libglvnd,
   libxdamage,
   libxi,
-  libXrandr,
+  libxrandr,
   libxfixes,
   wrapperDir ? "/run/wrappers/bin",
   gitUpdater,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libva
     libxdamage
     libxi
-    libXrandr
+    libxrandr
     libxfixes
   ];
 
diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
index b297fccacd28..1993c888667b 100644
--- a/pkgs/by-name/gp/gpustat/package.nix
+++ b/pkgs/by-name/gp/gpustat/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
   cmake,
   libxkbcommon,
   wayland,
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libxkbcommon
     wayland
   ];
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 112ab5dc6e98..45fe6d681f14 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -17,7 +17,7 @@
   libxdamage,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   pango,
   perl,
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libXrender
   ]
   ++ lib.optional xineramaSupport libxinerama
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 1f45b089b8f0..2512a77cb8e9 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -11,7 +11,7 @@
   libxft,
   libxinerama,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXrender,
   pkg-config,
   xorgproto,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxinerama
     libxpm
-    libXrandr
+    libxrandr
     libXrender
     xorgproto
   ];
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 0bb39e902402..40122ae5884e 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libxft,
   libXrender,
   libxdmcp,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libxft
     libXrender
     libxdmcp
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 512222e8781d..84872712659e 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -15,7 +15,7 @@
   libxi,
   libxcursor,
   libxdamage,
-  libXrandr,
+  libxrandr,
   libxcomposite,
   libxext,
   libxfixes,
@@ -55,7 +55,7 @@ let
     libxi
     libxcursor
     libxdamage
-    libXrandr
+    libxrandr
     libxcomposite
     libxext
     libxfixes
diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index 9e6e6f2c3828..c79a762cdc8a 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -19,7 +19,7 @@
   libxcursor,
   libxi,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   makeWrapper,
   mold,
   pango,
@@ -87,7 +87,7 @@ rustPlatform.buildRustPackage rec {
 
     # WINIT_UNIX_BACKEND=x11
     libxcursor
-    libXrandr
+    libxrandr
     libxi
     libx11
 
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 4f86bf7428e3..99793c5c76c7 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -25,7 +25,7 @@
   libxft,
   libxinerama,
   libxpm,
-  libXrandr,
+  libxrandr,
   libjpeg,
   libogg,
   libpng,
@@ -82,7 +82,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxft
     libxinerama
     libxpm
-    libXrandr
+    libxrandr
     libjpeg
     libogg
     libpng
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index a136722c976e..9d52d592496a 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -10,7 +10,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libei,
   libportal,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libXtst
     libxinerama
-    libXrandr
+    libxrandr
     libxdmcp
     libice
     libsm
diff --git a/pkgs/by-name/in/intel-gpu-tools/package.nix b/pkgs/by-name/in/intel-gpu-tools/package.nix
index bb08bf4a1242..839e191b7ed3 100644
--- a/pkgs/by-name/in/intel-gpu-tools/package.nix
+++ b/pkgs/by-name/in/intel-gpu-tools/package.nix
@@ -29,7 +29,7 @@
   libunwind,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libXv,
   openssl,
   peg,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libunwind
     libx11
     libxext
-    libXrandr
+    libxrandr
     libXv
     openssl
     peg
diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
index 7970133f394c..f11363f8db67 100644
--- a/pkgs/by-name/ka/katriawm/package.nix
+++ b/pkgs/by-name/ka/katriawm/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   libx11,
   libxft,
-  libXrandr,
+  libxrandr,
   pkg-config,
   gitUpdater,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXrandr
+    libxrandr
   ];
 
   outputs = [
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index 6020dd99bec9..62f9be07848d 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -22,7 +22,7 @@
   libx11,
   libxcomposite,
   libxext,
-  libXrandr,
+  libxrandr,
   libXScrnSaver,
   libXtst,
   libxshmfence,
@@ -58,7 +58,7 @@ let
     libx11
     libxcomposite
     libxext
-    libXrandr
+    libxrandr
     libXScrnSaver
     libXtst
     libxshmfence
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 0d6f19a2a6db..763d6c23fb2e 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -6,7 +6,7 @@
   jdk21,
   fontconfig,
   libxinerama,
-  libXrandr,
+  libxrandr,
   file,
   gtk3,
   glib,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libxinerama
-    libXrandr
+    libxrandr
     file
     gtk3
     glib
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index 5ca1f3f4733e..04467f2abc20 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -9,7 +9,7 @@
   libxi,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   glib,
   cairo,
   xdotool,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     libxi
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     glib
     cairo
     xdotool
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index f8d9a461f132..9cd9d0ed1757 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -12,7 +12,7 @@
   libstartup_notification,
   libGL,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   libxkbcommon,
@@ -88,7 +88,7 @@ buildPythonApplication rec {
     libunistring
     libcanberra
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     libxkbcommon
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index 52c27346048c..8d99c2881391 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -15,7 +15,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXxf86vm,
   libglvnd,
@@ -32,7 +32,7 @@ let
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libXxf86vm
     libglvnd
diff --git a/pkgs/by-name/li/librearp-lv2/package.nix b/pkgs/by-name/li/librearp-lv2/package.nix
index f4d61e08f9c3..5dd04fdf4c07 100644
--- a/pkgs/by-name/li/librearp-lv2/package.nix
+++ b/pkgs/by-name/li/librearp-lv2/package.nix
@@ -9,7 +9,7 @@
   libxcb-cursor,
   libxcb-keysyms,
   libxcb-util,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   alsa-lib,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-cursor
     libxcb-keysyms
     libxcb-util
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     alsa-lib
diff --git a/pkgs/by-name/li/librearp/package.nix b/pkgs/by-name/li/librearp/package.nix
index 93578ebb5bd9..52fe1e03ffce 100644
--- a/pkgs/by-name/li/librearp/package.nix
+++ b/pkgs/by-name/li/librearp/package.nix
@@ -9,7 +9,7 @@
   libxcb-cursor,
   libxcb-keysyms,
   libxcb-util,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   alsa-lib,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-cursor
     libxcb-keysyms
     libxcb-util
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     alsa-lib
diff --git a/pkgs/by-name/li/libvibrant/package.nix b/pkgs/by-name/li/libvibrant/package.nix
index 9d533dc7dc38..2967df353a2b 100644
--- a/pkgs/by-name/li/libvibrant/package.nix
+++ b/pkgs/by-name/li/libvibrant/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   libx11,
-  libXrandr,
+  libxrandr,
   linuxPackages,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
     linuxPackages.nvidia_x11.settings.libXNVCtrl
   ];
 
diff --git a/pkgs/by-name/li/libxfce4windowing/package.nix b/pkgs/by-name/li/libxfce4windowing/package.nix
index 9c11acb915e0..755b4e07c9dc 100644
--- a/pkgs/by-name/li/libxfce4windowing/package.nix
+++ b/pkgs/by-name/li/libxfce4windowing/package.nix
@@ -14,7 +14,7 @@
   libdisplay-info,
   libwnck,
   libx11,
-  libXrandr,
+  libxrandr,
   wayland,
   wayland-protocols,
   wlr-protocols,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdisplay-info
     libwnck
     libx11
-    libXrandr
+    libxrandr
     wayland
     wayland-protocols
     wlr-protocols
diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 44e5806a735a..63b02d09d5e6 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -21,7 +21,7 @@
   libxau,
   libxdmcp,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libdecor,
   libffi,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxdmcp
     libxpm
-    libXrandr
+    libxrandr
     libXxf86vm
     libdecor
     libffi
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 665b9d122566..5861f247d38f 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxkbcommon,
   libxext,
-  libXrandr,
+  libxrandr,
   libxi,
   libXScrnSaver,
   libxinerama,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxpresent
     libxext
-    libXrandr
+    libxrandr
     libxdmcp
   ]
   ++ lib.optionals waylandSupport [
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 15f5c3ec0f49..4f9b01ce0bfe 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -20,7 +20,7 @@
   libxfixes,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   zlib,
   udev, # for libudev
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     zlib
     udev
diff --git a/pkgs/by-name/ls/lsp-plugins/package.nix b/pkgs/by-name/ls/lsp-plugins/package.nix
index e7f52ff234e4..bd5df5a9eab2 100644
--- a/pkgs/by-name/ls/lsp-plugins/package.nix
+++ b/pkgs/by-name/ls/lsp-plugins/package.nix
@@ -8,7 +8,7 @@
   ladspaH,
   libGL,
   libGLU,
-  libXrandr,
+  libxrandr,
   libsndfile,
   lv2,
   php84,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     ladspaH
     libGL
     libGLU
-    libXrandr
+    libxrandr
     libsndfile
     lv2
   ];
diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 02433c8169ac..7a3eeb487c45 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -14,7 +14,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libxi,
   libxkbcommon,
   vulkan-loader,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     freetype
     libx11
     libxcursor
-    libXrandr
+    libxrandr
     libxi
     cairo
     pango
@@ -95,7 +95,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         freetype
         libx11
         libxcursor
-        libXrandr
+        libxrandr
         libxi
         libxkbcommon
         vulkan-loader
diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 89ab5877d4aa..9dfbbad7191c 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxext,
   libxfixes,
-  libXrandr,
+  libxrandr,
   libxcomposite,
   slop,
   icu,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxfixes
-    libXrandr
+    libxrandr
     libxcomposite
     slop
     icu
diff --git a/pkgs/by-name/ma/master_me/package.nix b/pkgs/by-name/ma/master_me/package.nix
index 6f53302ee3eb..700d724a87a9 100644
--- a/pkgs/by-name/ma/master_me/package.nix
+++ b/pkgs/by-name/ma/master_me/package.nix
@@ -5,7 +5,7 @@
   libGL,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   pkg-config,
   python3,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxext
-    libXrandr
+    libxrandr
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index a0180caf5f99..527ccfd8c466 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -11,7 +11,7 @@
   libxfixes,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   nix-update-script,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxcursor
     libxext
-    libXrandr
+    libxrandr
     libXrender
     libx11
     libxi
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 8ec5b2f29539..612048138d13 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -34,7 +34,7 @@
   libxfixes,
   libxi,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXScrnSaver,
   libxshmfence,
@@ -131,7 +131,7 @@ let
     libxfixes
     libxi
     libxkbcommon
-    libXrandr
+    libxrandr
     libXrender
     libXScrnSaver
     libxshmfence
diff --git a/pkgs/by-name/mi/midivisualizer/package.nix b/pkgs/by-name/mi/midivisualizer/package.nix
index 198f2c084063..3153073f5bf4 100644
--- a/pkgs/by-name/mi/midivisualizer/package.nix
+++ b/pkgs/by-name/mi/midivisualizer/package.nix
@@ -8,7 +8,7 @@
   libnotify,
   glfw,
   makeWrapper,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   gtk3,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     gtk3
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 67e3c11e6ba2..1312e6132f3f 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -30,7 +30,7 @@
   libxcb,
   libxdmcp,
   libxext,
-  libXrandr,
+  libxrandr,
   nix-update-script,
   onnxruntime,
   opencv4,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libxdmcp
     libxext
-    libXrandr
+    libxrandr
     onnxruntime
     opencv4
     openvr
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 11a46d1b2566..8027860df31b 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -17,7 +17,7 @@
   libXScrnSaver,
   libxext,
   libxpresent,
-  libXrandr,
+  libxrandr,
   libarchive,
   libass,
   libbluray,
@@ -220,7 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libGL
-    libXrandr
+    libxrandr
     libxpresent
     libXScrnSaver
   ]
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 5635bcea3d3a..337500cde283 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   enableCurl ? true,
   curl,
   openssl,
@@ -163,7 +163,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    libXrandr
+    libxrandr
   ]
   ++ lib.optionals enableCurl [
     curl
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 8c77ba1bb529..f7d4af0e6e87 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   libice,
   libsm,
   openssl,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    libXrandr
+    libxrandr
     libice
     libsm
     openssl
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 3d9358a05521..d5c70318d9b5 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -29,7 +29,7 @@
   xkeyboard_config,
   libxkbcommon,
   libxcb,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxau,
   libinput,
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     xkeyboard_config
     libxkbcommon
     libxcb
-    libXrandr
+    libxrandr
     libxinerama
     libxau
 
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index ec2503676c6d..b50e44850bc4 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -31,7 +31,7 @@
   xkeyboard_config,
   libxkbcommon,
   libxcb,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxau,
   libinput,
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     xkeyboard_config
     libxkbcommon
     libxcb
-    libXrandr
+    libxrandr
     libxinerama
     libxau
 
diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index 18f4b5791680..01e133723568 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -5,7 +5,7 @@
   lib,
   libGL,
   libx11,
-  libXrandr,
+  libxrandr,
   libpng,
   libjpeg,
   wayland,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
     libx11
-    libXrandr
+    libxrandr
     libGL
     libpng
     libjpeg
diff --git a/pkgs/by-name/ne/netsurf-browser/package.nix b/pkgs/by-name/ne/netsurf-browser/package.nix
index 8caed563c4bf..3b1c8b8932a0 100644
--- a/pkgs/by-name/ne/netsurf-browser/package.nix
+++ b/pkgs/by-name/ne/netsurf-browser/package.nix
@@ -10,7 +10,7 @@
   gtk2,
   gtk3,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libidn,
   libjpeg,
   libjxl,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     gperf
     libxcursor
-    libXrandr
+    libxrandr
     libidn
     libjpeg
     libjxl
diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
index 3d9bc7f50a1a..5cc93f94681f 100644
--- a/pkgs/by-name/no/noriskclient-launcher/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   noriskclient-launcher-unwrapped,
   pipewire,
@@ -57,7 +57,7 @@ symlinkJoin {
       libx11
       libxcursor
       libxext
-      libXrandr
+      libxrandr
       libXxf86vm
 
       # narrator support
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 11f0dc087941..60993705765a 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXrandr,
+  libxrandr,
   lua,
   makeWrapper,
   pkg-config,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libxinerama
-    libXrandr
+    libxrandr
     lua
     readline
   ];
diff --git a/pkgs/by-name/oc/ocelot-desktop/package.nix b/pkgs/by-name/oc/ocelot-desktop/package.nix
index 8daeb18865ad..acd2b27d908e 100644
--- a/pkgs/by-name/oc/ocelot-desktop/package.nix
+++ b/pkgs/by-name/oc/ocelot-desktop/package.nix
@@ -18,7 +18,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
 
   # runtime (path)
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
         libx11
         libxcursor
         libxext
-        libXrandr
+        libxrandr
         libXxf86vm
       ];
       runtimePrograms = lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 675f0effcca4..1d13a79da25f 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -9,7 +9,7 @@
   nasm,
   libx11,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libxi,
   libGL,
   libxkbcommon,
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     gtk3
     libxkbcommon
     wayland
diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index bb0343002d48..b155af5d7573 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libGL,
   gcc-unwrapped,
   copyDesktopItems,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libGL
   ];
 
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index cc22251fe297..fed3de3603dd 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -17,7 +17,7 @@
   libxfixes,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libglvnd,
   libpulseaudio,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libglvnd
     libpulseaudio
diff --git a/pkgs/by-name/oi/oilrush/package.nix b/pkgs/by-name/oi/oilrush/package.nix
index 59678040a181..c6ee63f1e205 100644
--- a/pkgs/by-name/oi/oilrush/package.nix
+++ b/pkgs/by-name/oi/oilrush/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   fontconfig,
   freetype,
@@ -93,7 +93,7 @@ stdenv.mkDerivation {
         libx11
         libxext
         libxinerama
-        libXrandr
+        libxrandr
       ]
     }\
              libUnigine_$arch.so
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
         libx11
         libxext
         libxinerama
-        libXrandr
+        libxrandr
       ]
     }\
              OilRush_$arch
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index efa52abc7a2d..73331667244c 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -21,7 +21,7 @@
   libxinerama,
   libxi,
   libXrender,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxcrypt,
   libxml2,
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxi
     libXrender
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index d45ea21df23e..bf1f1f274351 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxcursor,
   libxau,
-  libXrandr,
+  libxrandr,
   libice,
   libsm,
   imlib2,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxcursor
     libxau
-    libXrandr
+    libxrandr
     libice
     libsm
     libstartup_notification
diff --git a/pkgs/by-name/op/openscenegraph/package.nix b/pkgs/by-name/op/openscenegraph/package.nix
index 8a069ac83fd0..95e35c44172c 100644
--- a/pkgs/by-name/op/openscenegraph/package.nix
+++ b/pkgs/by-name/op/openscenegraph/package.nix
@@ -9,7 +9,7 @@
   doxygen,
   libx11,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libGLU,
   libGL,
   glib,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals (!stdenv.hostPlatform.isDarwin) [
       libx11
       libxinerama
-      libXrandr
+      libxrandr
       libGLU
       libGL
     ]
diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index d20cda6c6243..f3b81bd51a94 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -11,7 +11,7 @@
   libevdev,
   libnotify,
   libx11,
-  libXrandr,
+  libxrandr,
   makeDesktopItem,
   nixosTests,
   udev,
@@ -61,7 +61,7 @@ buildDotnetModule (finalAttrs: {
     libevdev
     libnotify
     libx11
-    libXrandr
+    libxrandr
     udev
   ];
 
diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
index 6a43c9d983f2..fa7c82846d09 100644
--- a/pkgs/by-name/op/openxr-loader/package.nix
+++ b/pkgs/by-name/op/openxr-loader/package.nix
@@ -6,7 +6,7 @@
   python3,
   libx11,
   libXxf86vm,
-  libXrandr,
+  libxrandr,
   vulkan-headers,
   libGL,
   vulkan-loader,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
     libXxf86vm
-    libXrandr
+    libxrandr
     wayland
   ];
 
diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index 3844efbc6d03..100b5810e37d 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -9,7 +9,7 @@
   libGL,
   vulkan-loader,
   wayland,
-  libXrandr,
+  libxrandr,
   libxcursor,
   libx11,
   libxi,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
   runtimeInputs = [
     libxkbcommon
     libGL
-    libXrandr
+    libxrandr
     libx11
     vulkan-loader
   ];
diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 48c583437036..da40c9eb4b8a 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -8,7 +8,7 @@
   extra-cmake-modules,
   ffmpeg,
   gtk3,
-  libXrandr,
+  libxrandr,
   libaio,
   libbacktrace,
   libpcap,
@@ -91,7 +91,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     libbacktrace
     libpcap
     libwebp
-    libXrandr
+    libxrandr
     lz4
     qtbase
     qtsvg
diff --git a/pkgs/by-name/pe/pekwm/package.nix b/pkgs/by-name/pe/pekwm/package.nix
index be85d787be06..0f3f0dea03d7 100644
--- a/pkgs/by-name/pe/pekwm/package.nix
+++ b/pkgs/by-name/pe/pekwm/package.nix
@@ -9,7 +9,7 @@
   libxft,
   libxinerama,
   libxpm,
-  libXrandr,
+  libxrandr,
   libjpeg,
   libpng,
   pkg-config,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxinerama
     libxpm
-    libXrandr
+    libxrandr
     libjpeg
     libpng
   ];
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 3733269c46b7..7221d9d3564d 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -19,7 +19,7 @@
   libxi,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
 
   makeDesktopItem,
   copyDesktopItems,
@@ -108,7 +108,7 @@ buildDotnetModule (finalAttrs: {
     libxi
     libxcursor
     libxext
-    libXrandr
+    libxrandr
   ];
 
   desktopItems = [
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 94e730476025..b15e0f0c1985 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libXrender,
-  libXrandr,
+  libxrandr,
   libxdmcp,
   libXtst,
   xvfb,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libXrender
-    libXrandr
+    libxrandr
     libxdmcp
     libXtst
     xvfb
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index 5de50832d61c..c899fd92e6d9 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   ladspaH,
 }:
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     ladspaH
   ];
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 76f3688857d1..e4385840c688 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -19,7 +19,7 @@
   libxi,
   libxcursor,
   libxdamage,
-  libXrandr,
+  libxrandr,
   libxcomposite,
   libxext,
   libxfixes,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libxi
     libxcursor
     libxdamage
-    libXrandr
+    libxrandr
     libxcomposite
     libxext
     libxfixes
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 0c326f16f500..a447e009ecb4 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -26,7 +26,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libnghttp2,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     libxcb
diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
index 97809fe7cadd..ef0f340a9756 100644
--- a/pkgs/by-name/po/portablemc/package.nix
+++ b/pkgs/by-name/po/portablemc/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxext,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libpulseaudio,
   libGL,
@@ -34,7 +34,7 @@ let
     libx11
     libxext
     libxcursor
-    libXrandr
+    libxrandr
     libXxf86vm
 
     # lwjgl
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index f8b0933b81ec..246640604bf6 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -24,7 +24,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXScrnSaver,
   libXtst,
@@ -132,7 +132,7 @@ stdenv.mkDerivation {
           libxext
           libxfixes
           libxi
-          libXrandr
+          libxrandr
           libXrender
           libXScrnSaver
           libxkbcommon
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index fe136977a426..3b51af160d22 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -32,7 +32,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libxcb,
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     nspr
diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 7b062c4b523f..1b4d4616e68e 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libjack2,
   libpulseaudio,
@@ -92,7 +92,7 @@ symlinkJoin {
         libx11
         libxcursor
         libxext
-        libXrandr
+        libxrandr
         libXxf86vm
 
         udev # oshi
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index cf7e57ec80ba..eff684124753 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -12,7 +12,7 @@
   libxext,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     libxext
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
   ];
 
diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
index 9f8e49daf741..decc5d20c9d8 100644
--- a/pkgs/by-name/pu/punes/package.nix
+++ b/pkgs/by-name/pu/punes/package.nix
@@ -10,7 +10,7 @@
   libGLU,
   alsa-lib,
   libx11,
-  libXrandr,
+  libxrandr,
   sndio,
   libsForQt5,
   qt6Packages,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libx11
-    libXrandr
+    libxrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isBSD [
     sndio
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index b66e9cb4371d..3b19e3bb753a 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   writableTmpDirAsHomeHook,
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index 3eebe1cffee3..562981788ff7 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXxf86dga,
   alsa-lib,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libxext,
   SDL2,
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     libx11
     libXxf86dga
     alsa-lib
-    libXrandr
+    libxrandr
     libXxf86vm
     libxext
     SDL2
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
     sed -i -e 's#Sys_LoadLibrary( "libpthread.so.0" )#Sys_LoadLibrary( "${glibc}/lib/libpthread.so.0" )#' code/unix/linux_snd.c
     sed -i -e 's#Sys_LoadLibrary( "libasound.so.2" )#Sys_LoadLibrary( "${alsa-lib}/lib/libasound.so.2" )#' code/unix/linux_snd.c
     sed -i -e 's#Sys_LoadLibrary( "libXxf86dga.so.1" )#Sys_LoadLibrary( "${libXxf86dga}/lib/libXxf86dga.so.1" )#' code/unix/x11_dga.c
-    sed -i -e 's#Sys_LoadLibrary( "libXrandr.so.2" )#Sys_LoadLibrary( "${libXrandr}/lib/libXrandr.so.2" )#' code/unix/x11_randr.c
+    sed -i -e 's#Sys_LoadLibrary( "libXrandr.so.2" )#Sys_LoadLibrary( "${libxrandr}/lib/libXrandr.so.2" )#' code/unix/x11_randr.c
     sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libXxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_randr.c
     sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libXxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_vidmode.c
     sed -i -e 's#"libcurl.so.4"#"${curl.out}/lib/libcurl.so.4"#' code/client/cl_curl.h
diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index 0be831151e78..ef06bf4f0af4 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -9,7 +9,7 @@
   libxinerama,
   libapplewm,
   xorgproto,
-  libXrandr,
+  libxrandr,
   libxext,
 }:
 
@@ -33,7 +33,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxinerama
     libapplewm
     xorgproto
-    libXrandr
+    libxrandr
     libxext
     pixman
   ];
diff --git a/pkgs/by-name/ra/radiance-vj/package.nix b/pkgs/by-name/ra/radiance-vj/package.nix
index 1c2b4bbc44fd..8d6e7363cdbc 100644
--- a/pkgs/by-name/ra/radiance-vj/package.nix
+++ b/pkgs/by-name/ra/radiance-vj/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxpresent,
   libxfixes,
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libxinerama
     libxpresent
     libxfixes
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage rec {
           libx11
           libxcursor
           libxi
-          libXrandr
+          libxrandr
           libxinerama
           libxpresent
           libxfixes
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index 027e30e60e28..c8844b4d7da0 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -9,7 +9,7 @@
   libxft,
   libxi,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXt,
   libXtst,
   perl,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxi
     libxpm
-    libXrandr
+    libxrandr
     libXt
     libXtst
     perl
diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
index ad7e82e3f496..43d1b673cc48 100644
--- a/pkgs/by-name/re/reevr/package.nix
+++ b/pkgs/by-name/re/reevr/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   writableTmpDirAsHomeHook,
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index c9075e53b0fa..7512b57f8d7b 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   lib,
   libxi,
-  libXrandr,
+  libxrandr,
   libXt,
   libXtst,
 }:
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   buildInputs = [
     libxi
-    libXrandr
+    libxrandr
     libXt
     libXtst
   ];
diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index b97ac9fb3504..bc083dab3e34 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   mpg123,
   pipewire,
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     pipewire
   ];
diff --git a/pkgs/by-name/ri/rigsofrods-bin/package.nix b/pkgs/by-name/ri/rigsofrods-bin/package.nix
index ea327f6e232c..d723d97c8903 100644
--- a/pkgs/by-name/ri/rigsofrods-bin/package.nix
+++ b/pkgs/by-name/ri/rigsofrods-bin/package.nix
@@ -9,7 +9,7 @@
   libice,
   libsm,
   libx11,
-  libXrandr,
+  libxrandr,
   zlib,
   alsa-lib,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     libice
     libsm
     libx11
-    libXrandr
+    libxrandr
     stdenv.cc.cc
     zlib
   ];
diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 3317bc65ebee..d0c44fffec29 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -21,7 +21,7 @@
   libx11,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
   libxcb,
   withWayland ? !stdenv.hostPlatform.isDarwin,
   wayland,
@@ -41,7 +41,7 @@ let
       libx11
       libxcursor
       libxi
-      libXrandr
+      libxrandr
       libxcb
     ]
     ++ lib.optionals withWayland [
diff --git a/pkgs/by-name/ri/ripplerx/package.nix b/pkgs/by-name/ri/ripplerx/package.nix
index a28b247f9672..78dac04e448b 100644
--- a/pkgs/by-name/ri/ripplerx/package.nix
+++ b/pkgs/by-name/ri/ripplerx/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   nix-update-script,
   makeDesktopItem,
   copyDesktopItems,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
   ];
 
   env = {
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 733056ae9f1d..70ce21eb480a 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -20,7 +20,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libdrm,
@@ -54,7 +54,7 @@ let
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libdrm
     libxcb
     libxkbcommon
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 15662525b797..a60b9ad05261 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -9,7 +9,7 @@
   alsa-lib,
   wayland,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libxi,
   libx11,
   libxcb,
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ]
     ++ lib.optionals withX11 [
       libxcursor
-      libXrandr
+      libxrandr
       libxi
       libx11
       libxcb
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 7e71a5f6bb3a..1596cf56a0aa 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -22,7 +22,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
   udev,
   SDL2,
   SDL2_mixer,
@@ -75,7 +75,7 @@ buildDotnetModule rec {
     libxcursor
     libxext
     libxi
-    libXrandr
+    libxrandr
     gtk3
 
     # Headless executable
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index ef99c861be79..880c8159b101 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -22,7 +22,7 @@
   libxfixes,
   libx11,
   libxi,
-  libXrandr,
+  libxrandr,
   libxcursor,
   freetype,
   libxinerama,
@@ -50,7 +50,7 @@ let
     libxfixes
     libx11
     libxi
-    libXrandr
+    libxrandr
     libxcursor
     freetype
     libxinerama
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index 3d23e9b2a3bc..968dbd1a934f 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libxcrypt,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   librep,
   makeWrapper,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxcrypt
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     librep
     pango
diff --git a/pkgs/by-name/sc/sct/package.nix b/pkgs/by-name/sc/sct/package.nix
index c807b9cd9ca4..1006f73c571c 100644
--- a/pkgs/by-name/sc/sct/package.nix
+++ b/pkgs/by-name/sc/sct/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   libx11,
-  libXrandr,
+  libxrandr,
   xorgproto,
 }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
     xorgproto
   ];
 
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 26be0e3aacfa..4f6be2a4e366 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -24,7 +24,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libxtst,
   ninja,
   nix-update-script,
@@ -152,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxext
       libxfixes
       libxi
-      libXrandr
+      libxrandr
       libxtst
     ]
     ++ [
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index fcd426ab02d3..d1fe5aaed595 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxfixes,
-  libXrandr,
+  libxrandr,
   libXrender,
   makeDesktopItem,
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxfixes
-    libXrandr
+    libxrandr
     libXrender
     (lib.getLib stdenv.cc.cc)
   ];
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 0961d45ee3a9..995c3ae51841 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -18,7 +18,7 @@
   libxi,
   libx11,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libXrender,
   libxcb-image,
 }:
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxi
     libxcursor
-    libXrandr
+    libxrandr
     libXrender
     libxcb-image
   ];
diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
index f43818f8204d..ad80fd61ef70 100644
--- a/pkgs/by-name/sf/sfml_2/package.nix
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -16,7 +16,7 @@
   udev,
   libx11,
   libxcursor,
-  libXrandr,
+  libxrandr,
   libXrender,
   libxcb-image,
 }:
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
     libxcursor
-    libXrandr
+    libxrandr
     libXrender
     libxcb-image
   ];
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index de623dae0d29..4e3a89eb1fea 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
 }:
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/sh/shod/package.nix b/pkgs/by-name/sh/shod/package.nix
index e91e1359dbca..22cebfc94b21 100644
--- a/pkgs/by-name/sh/shod/package.nix
+++ b/pkgs/by-name/sh/shod/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxft,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXrender,
   conf ? null,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxft
     libxpm
-    libXrandr
+    libxrandr
     libXrender
   ];
 
diff --git a/pkgs/by-name/sh/show-midi/package.nix b/pkgs/by-name/sh/show-midi/package.nix
index 332b0e95b1b9..cc1001fac017 100644
--- a/pkgs/by-name/sh/show-midi/package.nix
+++ b/pkgs/by-name/sh/show-midi/package.nix
@@ -6,7 +6,7 @@
   alsa-lib,
   freetype,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     freetype
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libxcursor
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index e90e430d35c6..19de13aed8e3 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -28,7 +28,7 @@
   libxi,
   libxcursor,
   libxdamage,
-  libXrandr,
+  libxrandr,
   libxcomposite,
   libxext,
   libxfixes,
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     libappindicator-gtk3
diff --git a/pkgs/by-name/sl/slock/package.nix b/pkgs/by-name/sl/slock/package.nix
index a0c6bb015a6b..bf54026db1c5 100644
--- a/pkgs/by-name/sl/slock/package.nix
+++ b/pkgs/by-name/sl/slock/package.nix
@@ -6,7 +6,7 @@
   xorgproto,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libxcrypt,
   config,
   conf ? config.slock.conf or null,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libx11
     libxext
-    libXrandr
+    libxrandr
     libxcrypt
   ]
   ++ extraLibs;
diff --git a/pkgs/by-name/sm/smallwm/package.nix b/pkgs/by-name/sm/smallwm/package.nix
index 62f1b2bd83c2..225b42056917 100644
--- a/pkgs/by-name/sm/smallwm/package.nix
+++ b/pkgs/by-name/sm/smallwm/package.nix
@@ -5,7 +5,7 @@
   doxygen,
   graphviz,
   libx11,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 17999c81a52e..701c51e1a471 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -27,7 +27,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libxcb,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     nspr
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 39919d9e92e5..57701e16fbd4 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -10,7 +10,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXv,
   libepoxy,
   libpng,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtkmm3
     libepoxy
     libxdmcp
-    libXrandr
+    libxrandr
     pcre2
     portaudio
     SDL2
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 65c9123764fd..f5fd58107f30 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxdmcp,
   libxext,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     libxdmcp
     libxext
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index 37f0ad5fb9e9..16797134372c 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxdmcp,
   libxext,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     libxdmcp
     libxext
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 63ae1bc6c454..16e8a36824e7 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxdmcp,
   libxext,
@@ -78,7 +78,7 @@ stdenv.mkDerivation {
     libxcomposite
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     libxdmcp
     libxext
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index 7e66f3c3d7a7..c522565b56fa 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -11,7 +11,7 @@
   libxcomposite,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxdmcp,
   libxext,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
     libxdmcp
     libxext
diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index d400fd6c0ec0..89c44f0326da 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libjack2,
   libopus,
   curl,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
   ];
 
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath (finalAttrs.runtimeDependencies)}";
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index 7ac4f3ffc5f8..e71bee15ac31 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
 
   git,
   xdg-utils,
@@ -58,7 +58,7 @@ buildDotnetModule (finalAttrs: {
     libxcursor
     libxext
     libxi
-    libXrandr
+    libxrandr
   ];
 
   # Note: users can use `.overrideAttrs` to append to this list
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index fcd4cb1a0f85..5f419d4cc225 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libxcursor,
   libxext,
-  libXrandr,
+  libxrandr,
   libGL,
   freetype,
   glib,
@@ -92,7 +92,7 @@ buildDotnetModule rec {
     libxi
     libxcursor
     libxext
-    libXrandr
+    libxrandr
     at-spi2-atk
     at-spi2-core
     libxkbcommon
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index cbe06d6a9dc6..23f422d59172 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libbsd,
   pkg-config,
-  libXrandr,
+  libxrandr,
   libxcursor,
   libxft,
   libXt,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    libXrandr
+    libxrandr
     libxcursor
     libxft
     libXt
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index ea417cb78f02..218d54fc5499 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -8,7 +8,7 @@
   plib,
   openal,
   freealut,
-  libXrandr,
+  libxrandr,
   xorgproto,
   libxext,
   libsm,
@@ -49,7 +49,7 @@ let
     plib
     openal
     freealut
-    libXrandr
+    libxrandr
     libxext
     libsm
     libice
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     plib
     openal
     freealut
-    libXrandr
+    libxrandr
     xorgproto
     libxext
     libsm
diff --git a/pkgs/by-name/sp/spice-autorandr/package.nix b/pkgs/by-name/sp/spice-autorandr/package.nix
index d73fbd52bffc..c98aacf82971 100644
--- a/pkgs/by-name/sp/spice-autorandr/package.nix
+++ b/pkgs/by-name/sp/spice-autorandr/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   autoreconfHook,
   libx11,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index 3d6b3ad97864..813fa2eb0fe9 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -8,7 +8,7 @@
   glib,
   libpciaccess,
   libxcb,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxfixes,
   dbus,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libdrm
     libpciaccess
     libxcb
-    libXrandr
+    libxrandr
     libxinerama
     libxfixes
     dbus
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index b292927a9dd0..9d9bec7824d5 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -8,7 +8,7 @@
   pixman,
   alsa-lib,
   openssl,
-  libXrandr,
+  libxrandr,
   libxfixes,
   libxext,
   libXrender,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libcacard
     libjpeg
diff --git a/pkgs/by-name/sr/srandrd/package.nix b/pkgs/by-name/sr/srandrd/package.nix
index 2b2e99019017..652780b2e948 100644
--- a/pkgs/by-name/sr/srandrd/package.nix
+++ b/pkgs/by-name/sr/srandrd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
     libxinerama
   ];
 
diff --git a/pkgs/by-name/st/stochas/package.nix b/pkgs/by-name/st/stochas/package.nix
index 42f69da6915f..ed98735d03d2 100644
--- a/pkgs/by-name/st/stochas/package.nix
+++ b/pkgs/by-name/st/stochas/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxext,
   libxcursor,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxext
     libxcursor
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index 9ac6a722befb..0b4ce473dbc9 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
 
   buildVST3 ? true,
   buildLV2 ? true,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
   ]
   ++ lib.optionals buildLV2 [ lv2 ];
 
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 62d88180f748..d3474dbfc306 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -19,7 +19,7 @@
   libxkbfile,
   libxi,
   libXtst,
-  libXrandr,
+  libxrandr,
   libxinerama,
   xkeyboard-config,
   xinput,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxi
     libXtst
-    libXrandr
+    libxrandr
     libxinerama
     libxkbfile
     xinput
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index ca60db8e07e5..49dd3d0915f6 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -5,7 +5,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXrandr,
+  libxrandr,
   stdenv,
   lib,
   alsa-lib,
@@ -52,7 +52,7 @@ let
     libxext
     libxfixes
     libxkbcommon
-    libXrandr
+    libxrandr
     nspr
     nss
     pango
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index cef9e752ba22..2b20fdbc0bd3 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -32,7 +32,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXrandr,
+  libxrandr,
   libxkbfile,
   pango,
   systemd,
@@ -68,7 +68,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXrandr
+    libxrandr
     libxkbfile
     pango
     pciutils
diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
index ed988fac94ce..8a3a72d1ae16 100644
--- a/pkgs/by-name/ti/time12/package.nix
+++ b/pkgs/by-name/ti/time12/package.nix
@@ -13,7 +13,7 @@
   libxdmcp,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXtst,
   writableTmpDirAsHomeHook,
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXtst
   ];
 
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 85951126ad59..65e47b332c39 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -16,7 +16,7 @@
   libxcomposite,
   libxdamage,
   libx11,
-  libXrandr,
+  libxrandr,
   librsvg,
   libpthread-stubs,
   libxdmcp,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxdamage
     libx11
-    libXrandr
+    libxrandr
     librsvg
     libpthread-stubs
     libxdmcp
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index def3a55abc33..ad63808190fb 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrandr,
+  libxrandr,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "Tkmm";
@@ -55,7 +55,7 @@ buildDotnetModule (finalAttrs: {
     libxcursor
     libxext
     libxi
-    libXrandr
+    libxrandr
   ];
 
   enableParallelBuilding = false;
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 8543629d7ee1..8a880c98440a 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -13,7 +13,7 @@
   pulseaudio,
   libxext,
   libx11,
-  libXrandr,
+  libxrandr,
   glibc,
   cairo,
   libva,
@@ -86,7 +86,7 @@ buildFHSEnv {
     coreutils
     libx11
     libxext
-    libXrandr
+    libxrandr
     glibc
     libdrm
     libGL
diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index 092f6dfb609d..08672ba4982f 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -10,7 +10,7 @@
   curl,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libjack2,
 }:
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     curl
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libjack2
   ];
diff --git a/pkgs/by-name/to/tonelib-jam/package.nix b/pkgs/by-name/to/tonelib-jam/package.nix
index 1f27b987a481..efb84425eef4 100644
--- a/pkgs/by-name/to/tonelib-jam/package.nix
+++ b/pkgs/by-name/to/tonelib-jam/package.nix
@@ -10,7 +10,7 @@
   curl,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libjack2,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     curl
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libjack2
   ];
diff --git a/pkgs/by-name/to/tonelib-metal/package.nix b/pkgs/by-name/to/tonelib-metal/package.nix
index db32a8cb1c83..67b825d2a4dd 100644
--- a/pkgs/by-name/to/tonelib-metal/package.nix
+++ b/pkgs/by-name/to/tonelib-metal/package.nix
@@ -11,7 +11,7 @@
   curl,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libjack2,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     curl
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libjack2
   ];
diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
index 6eccf15248db..3b94e3af767d 100644
--- a/pkgs/by-name/to/tonelib-noisereducer/package.nix
+++ b/pkgs/by-name/to/tonelib-noisereducer/package.nix
@@ -11,7 +11,7 @@
   curl,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libjack2,
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     curl
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libjack2
   ];
diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index c0902d5c21d6..8e15c1ce2d15 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -10,7 +10,7 @@
   curl,
   libxcursor,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libjack2,
 }:
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     curl
     libxcursor
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libjack2
   ];
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 496bfc58430e..8fa1c69a8f6e 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -15,7 +15,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXxf86vm,
   libglvnd,
@@ -33,7 +33,7 @@ let
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libXxf86vm
     libglvnd
diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
index af44d02c9e19..f3144615ac35 100644
--- a/pkgs/by-name/tu/tunefish/package.nix
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
index fbf8c663f556..5474f2b31caf 100644
--- a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libjack2,
   pkg-config,
   stdenv,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libjack2
   ];
 
diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
index bf4f6ceb10db..ec5c3cd23faa 100644
--- a/pkgs/by-name/uh/uhhyou-plugins/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins/package.nix
@@ -14,7 +14,7 @@
   libxcb-keysyms,
   libxkbcommon,
   libx11,
-  libXrandr,
+  libxrandr,
   libxinerama,
   libxcursor,
   pango,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-keysyms
     libxkbcommon
     libx11
-    libXrandr
+    libxrandr
     libxinerama
     libxcursor
     pango
diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 29d663b55ae9..02f1845c938a 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   freetype,
   fontconfig,
   libXrender,
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
     libx11
     stdenv.cc.cc
     libxext
-    libXrandr
+    libxrandr
     freetype
     fontconfig
     libXrender
diff --git a/pkgs/by-name/un/unigine-valley/package.nix b/pkgs/by-name/un/unigine-valley/package.nix
index 394164ec62f8..34cf3e94bd07 100644
--- a/pkgs/by-name/un/unigine-valley/package.nix
+++ b/pkgs/by-name/un/unigine-valley/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libglvnd,
   openal,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libglvnd
     openal
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 4a6746231dd4..07527c5f1f89 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -31,7 +31,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXScrnSaver,
   libXtst,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXScrnSaver
     libXtst
diff --git a/pkgs/by-name/va/vaporizer2/package.nix b/pkgs/by-name/va/vaporizer2/package.nix
index f40dd736b09e..9a55bf040731 100644
--- a/pkgs/by-name/va/vaporizer2/package.nix
+++ b/pkgs/by-name/va/vaporizer2/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libjack2,
 }:
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libjack2
   ];
 
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 6a8c67d8b99f..410d2f4c8747 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxi,
-  libXrandr,
+  libxrandr,
   libXxf86vm,
   libXtst,
   copyDesktopItems,
@@ -26,7 +26,7 @@ let
     libx11
     libxcursor
     libxi
-    libXrandr
+    libxrandr
     libXxf86vm
     libXtst
     fontconfig
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index ffc47e3715f4..8de755084a98 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxi,
   libxcursor,
-  libXrandr,
+  libxrandr,
   wayland,
   stdenv,
 }:
@@ -98,7 +98,7 @@ rustPlatform.buildRustPackage {
         libx11
         libxi
         libxcursor
-        libXrandr
+        libxrandr
         vulkan-loader
       ]
       ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform wayland) [
diff --git a/pkgs/by-name/vi/vibrantlinux/package.nix b/pkgs/by-name/vi/vibrantlinux/package.nix
index 84be8c2ed8fb..829666b98960 100644
--- a/pkgs/by-name/vi/vibrantlinux/package.nix
+++ b/pkgs/by-name/vi/vibrantlinux/package.nix
@@ -5,7 +5,7 @@
   cmake,
   libvibrant,
   libxcb,
-  libXrandr,
+  libxrandr,
   pkg-config,
   qt6,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libvibrant
     libxcb
-    libXrandr
+    libxrandr
     qt6.qtbase
     qt6.qttools
   ];
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 5d506f971a85..f03e611882ea 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -18,7 +18,7 @@
   libxcomposite,
   libxdamage,
   libXtst,
-  libXrandr,
+  libxrandr,
   alsa-lib,
   dbus,
   cups,
@@ -120,7 +120,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxdamage
     libXtst
-    libXrandr
+    libxrandr
     atk
     at-spi2-atk
     at-spi2-core
diff --git a/pkgs/by-name/vu/vulkan-extension-layer/package.nix b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
index e0ea5f43a252..31ffe26e9f2d 100644
--- a/pkgs/by-name/vu/vulkan-extension-layer/package.nix
+++ b/pkgs/by-name/vu/vulkan-extension-layer/package.nix
@@ -9,7 +9,7 @@
   vulkan-utility-libraries,
   jq,
   libx11,
-  libXrandr,
+  libxrandr,
   libxcb,
   wayland,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
     vulkan-utility-libraries
     libx11
-    libXrandr
+    libxrandr
     libxcb
     wayland
   ];
diff --git a/pkgs/by-name/vu/vulkan-loader/package.nix b/pkgs/by-name/vu/vulkan-loader/package.nix
index 62e48661a41f..cd1eae906799 100644
--- a/pkgs/by-name/vu/vulkan-loader/package.nix
+++ b/pkgs/by-name/vu/vulkan-loader/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libxcb,
-  libXrandr,
+  libxrandr,
   wayland,
   moltenvk,
   vulkan-headers,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableX11 [
     libx11
     libxcb
-    libXrandr
+    libxrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
diff --git a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
index ff752f864944..eb93c4f4395b 100644
--- a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
@@ -9,7 +9,7 @@
   jsoncpp,
   libx11,
   libxdmcp,
-  libXrandr,
+  libxrandr,
   libffi,
   libxcb,
   pkg-config,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     jsoncpp
     libx11
     libxdmcp
-    libXrandr
+    libxrandr
     libffi
     libxcb
     valijson
diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index fff354c8abeb..c8b0574c0a40 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -12,7 +12,7 @@
   libxau,
   libxcb,
   libxdmcp,
-  libXrandr,
+  libxrandr,
   vulkan-headers,
   vulkan-loader,
   vulkan-volk,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libxau
     libxcb
     libxdmcp
-    libXrandr
+    libxrandr
     wayland
     wayland-protocols
   ]
diff --git a/pkgs/by-name/vu/vulkan-validation-layers/package.nix b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
index 9696604519be..5cf659e9f551 100644
--- a/pkgs/by-name/vu/vulkan-validation-layers/package.nix
+++ b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
@@ -13,7 +13,7 @@
   libxau,
   libxcb,
   libxdmcp,
-  libXrandr,
+  libxrandr,
   spirv-headers,
   spirv-tools,
   vulkan-headers,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxau
     libxdmcp
-    libXrandr
+    libxrandr
     libffi
     libxcb
     wayland
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index f1136587666f..5fa0b5fc964e 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -16,7 +16,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXrandr,
+  libxrandr,
   libgbm,
   expat,
   libxcb,
@@ -85,7 +85,7 @@ let
       libxdamage
       libxext
       libxfixes
-      libXrandr
+      libxrandr
       libgbm
       expat
       libxcb
diff --git a/pkgs/by-name/wa/wayst/package.nix b/pkgs/by-name/wa/wayst/package.nix
index 9b0de4717f50..73d75c4b7e36 100644
--- a/pkgs/by-name/wa/wayst/package.nix
+++ b/pkgs/by-name/wa/wayst/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   libGL,
   libx11,
-  libXrandr,
+  libxrandr,
   libxcb,
   libxkbcommon,
   utf8proc,
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     libGL
     libxcb
     libxkbcommon
-    libXrandr
+    libxrandr
     utf8proc
     wayland
   ];
diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index b35d927cfc63..9bb8e1bbcf27 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -5,7 +5,7 @@
   lib,
   libx11,
   libxext,
-  libXrandr,
+  libxrandr,
   libxcb,
   libxkbcommon,
   nix-update-script,
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage rec {
     dbus
     libx11
     libxext
-    libXrandr
+    libxrandr
     libxcb
     libxkbcommon
     openssl
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index ec24d8f3cb1f..58f84f68f5b3 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -40,7 +40,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXtst,
   libxshmfence,
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxi
-    libXrandr
+    libxrandr
     libXrender
     libXtst
     libxshmfence
diff --git a/pkgs/by-name/wi/windowchef/package.nix b/pkgs/by-name/wi/windowchef/package.nix
index 7d06b697c4a1..0fa99d80fa09 100644
--- a/pkgs/by-name/wi/windowchef/package.nix
+++ b/pkgs/by-name/wi/windowchef/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libxcb,
-  libXrandr,
+  libxrandr,
   libxcb-util,
   libxcb-keysyms,
   libxcb-wm,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxcb
-    libXrandr
+    libxrandr
     libxcb-util
     libxcb-keysyms
     libxcb-wm
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 3b0163af5b66..706b21f4891e 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -12,7 +12,7 @@
   libxinerama,
   libxmu,
   libxpm,
-  libXrandr,
+  libxrandr,
   libXres,
   libexif,
   libjpeg,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxmu
     libxpm
-    libXrandr
+    libxrandr
     libXres
     libexif
     libjpeg
diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 1b16d8e8f1fd..8a0dac1d20f3 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -30,7 +30,7 @@
   librsvg,
   libva,
   libx11,
-  libXrandr,
+  libxrandr,
   makeDesktopItem,
   nix-update-script,
   nlohmann_json,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
     libGL
     libx11
-    libXrandr
+    libxrandr
     openxr-loader
     shaderc
     systemd
diff --git a/pkgs/by-name/wm/wmfs/package.nix b/pkgs/by-name/wm/wmfs/package.nix
index b47bf55923cb..273c2c920d85 100644
--- a/pkgs/by-name/wm/wmfs/package.nix
+++ b/pkgs/by-name/wm/wmfs/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   libx11,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libxpm,
   libxft,
   imlib2,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     imlib2
     libx11
     libxinerama
-    libXrandr
+    libxrandr
     libxpm
     libxft
   ];
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index 4943314ec98e..1735cf3fea31 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -7,7 +7,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   libixp,
   pkg-config,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     libxext
     libxft
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     libixp
     txt2tags
diff --git a/pkgs/by-name/xc/xcalib/package.nix b/pkgs/by-name/xc/xcalib/package.nix
index 1385eea91b3a..2ded8453a457 100644
--- a/pkgs/by-name/xc/xcalib/package.nix
+++ b/pkgs/by-name/xc/xcalib/package.nix
@@ -6,7 +6,7 @@
   ninja,
   libx11,
   libXxf86vm,
-  libXrandr,
+  libxrandr,
   samurai,
   fetchpatch,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXxf86vm
-    libXrandr
+    libxrandr
     samurai
   ];
 
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index c0d8b165f57b..ba9a654b97c7 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -8,7 +8,7 @@
   libxext,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   ncurses,
   pixman,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     ncurses
     udev
diff --git a/pkgs/by-name/xf/xfce4-screensaver/package.nix b/pkgs/by-name/xf/xfce4-screensaver/package.nix
index 4cecea4c7e2d..24bbae58e2ae 100644
--- a/pkgs/by-name/xf/xfce4-screensaver/package.nix
+++ b/pkgs/by-name/xf/xfce4-screensaver/package.nix
@@ -16,7 +16,7 @@
   gtk3,
   libx11,
   libXScrnSaver,
-  libXrandr,
+  libxrandr,
   libwnck,
   libxfce4ui,
   libxfce4util,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libx11
     libXScrnSaver
-    libXrandr
+    libxrandr
     libwnck
     libxfce4ui
     libxfce4util
diff --git a/pkgs/by-name/xi/xiccd/package.nix b/pkgs/by-name/xi/xiccd/package.nix
index 72751da6d3b9..d5923698086b 100644
--- a/pkgs/by-name/xi/xiccd/package.nix
+++ b/pkgs/by-name/xi/xiccd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  libXrandr,
+  libxrandr,
   glib,
   colord,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXrandr
+    libxrandr
     glib
     colord
   ];
diff --git a/pkgs/by-name/xl/xlibinput-calibrator/package.nix b/pkgs/by-name/xl/xlibinput-calibrator/package.nix
index 49c4abeb7431..cdd416124159 100644
--- a/pkgs/by-name/xl/xlibinput-calibrator/package.nix
+++ b/pkgs/by-name/xl/xlibinput-calibrator/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxi,
-  libXrandr,
+  libxrandr,
   txt2man,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxi
-    libXrandr
+    libxrandr
   ];
 
   installFlags = [ "prefix=$(out)" ];
diff --git a/pkgs/by-name/xp/xpointerbarrier/package.nix b/pkgs/by-name/xp/xpointerbarrier/package.nix
index a10c63b2d247..7266a42651b1 100644
--- a/pkgs/by-name/xp/xpointerbarrier/package.nix
+++ b/pkgs/by-name/xp/xpointerbarrier/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxfixes,
-  libXrandr,
+  libxrandr,
   gitUpdater,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxfixes
-    libXrandr
+    libxrandr
   ];
 
   makeFlags = [ "prefix=$(out)" ];
diff --git a/pkgs/by-name/xr/xrandr-invert-colors/package.nix b/pkgs/by-name/xr/xrandr-invert-colors/package.nix
index 8cbf313d8540..ec2d7afad27b 100644
--- a/pkgs/by-name/xr/xrandr-invert-colors/package.nix
+++ b/pkgs/by-name/xr/xrandr-invert-colors/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libXrandr,
+  libxrandr,
   libxcb,
 }:
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    libXrandr
+    libxrandr
     libxcb
   ];
 
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index 75128bf257ec..92a2d103e90b 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -16,7 +16,7 @@
   libxft,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXt,
   libXxf86vm,
   libxml2,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXt
     libXxf86vm
     libxml2
diff --git a/pkgs/by-name/xs/xsct/package.nix b/pkgs/by-name/xs/xsct/package.nix
index f6eb8e80bc8c..25c4705fa810 100644
--- a/pkgs/by-name/xs/xsct/package.nix
+++ b/pkgs/by-name/xs/xsct/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   gitUpdater,
   libx11,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 58f846bb2125..ce0397d1c549 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -8,7 +8,7 @@
   libxcomposite,
   libxft,
   libxmu,
-  libXrandr,
+  libxrandr,
   libxext,
   libXScrnSaver,
   pam,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxft
     libxmu
-    libXrandr
+    libxrandr
     libxext
     libXScrnSaver
     pam
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 59a1d84334e7..9a5e1ff55ea5 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libxinerama,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   libXScrnSaver,
   libXxf86vm,
   udev,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxkbcommon
-    libXrandr
+    libxrandr
     libXScrnSaver
     libXxf86vm
     udev
diff --git a/pkgs/by-name/ye/yeahconsole/package.nix b/pkgs/by-name/ye/yeahconsole/package.nix
index b3340616120c..d981eed07874 100644
--- a/pkgs/by-name/ye/yeahconsole/package.nix
+++ b/pkgs/by-name/ye/yeahconsole/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXrandr,
+  libxrandr,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXrandr
+    libxrandr
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index b661cfe2c22c..1b220e0eac10 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libglvnd,
 }:
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libglvnd
   ];
 
diff --git a/pkgs/by-name/zl/zlcompressor/package.nix b/pkgs/by-name/zl/zlcompressor/package.nix
index 56e12311ab6c..2d9852abe9d7 100644
--- a/pkgs/by-name/zl/zlcompressor/package.nix
+++ b/pkgs/by-name/zl/zlcompressor/package.nix
@@ -20,7 +20,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libepoxy,
   libjack2,
   libxkbcommon,
@@ -60,7 +60,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libepoxy
     libjack2
     libxkbcommon
diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
index 9f0d3c41a8a0..91318d2abaa7 100644
--- a/pkgs/by-name/zl/zlequalizer/package.nix
+++ b/pkgs/by-name/zl/zlequalizer/package.nix
@@ -20,7 +20,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libepoxy,
   libjack2,
   libxkbcommon,
@@ -60,7 +60,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libepoxy
     libjack2
     libxkbcommon
diff --git a/pkgs/by-name/zl/zlsplitter/package.nix b/pkgs/by-name/zl/zlsplitter/package.nix
index e7b234b4527d..fd2f7e4aa15f 100644
--- a/pkgs/by-name/zl/zlsplitter/package.nix
+++ b/pkgs/by-name/zl/zlsplitter/package.nix
@@ -20,7 +20,7 @@
   libxcursor,
   libxext,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libepoxy,
   libjack2,
   libxkbcommon,
@@ -60,7 +60,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    libXrandr
+    libxrandr
     libepoxy
     libjack2
     libxkbcommon
diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
index 3d13785bd172..0b99d8209d29 100644
--- a/pkgs/development/compilers/fbc/default.nix
+++ b/pkgs/development/compilers/fbc/default.nix
@@ -9,7 +9,7 @@
   libx11,
   libxext,
   libxpm,
-  libXrandr,
+  libxrandr,
   ncurses,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxpm
-    libXrandr
+    libxrandr
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 8144d2e278f7..05a0568cd13d 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -13,7 +13,7 @@
 
   libxdamage,
   libXxf86vm,
-  libXrandr,
+  libxrandr,
   libxi,
   libxcursor,
   libXrender,
@@ -137,7 +137,7 @@ jdk.overrideAttrs (oldAttrs: rec {
       lib.makeLibraryPath [
         libxdamage
         libXxf86vm
-        libXrandr
+        libxrandr
         libxi
         libxcursor
         libXrender
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 8318e81b52e3..0a89a16c6efb 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -38,7 +38,7 @@
   libxi,
   libxinerama,
   libxcursor,
-  libXrandr,
+  libxrandr,
   fontconfig,
 
   setJavaClassPath,
@@ -285,7 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxcursor
-    libXrandr
+    libxrandr
     fontconfig
   ]
   ++ lib.optionals (atLeast11 && !atLeast21) [
diff --git a/pkgs/development/libraries/irrlicht/default.nix b/pkgs/development/libraries/irrlicht/default.nix
index 0805b18c08e3..8a2e5f64b04d 100644
--- a/pkgs/development/libraries/irrlicht/default.nix
+++ b/pkgs/development/libraries/irrlicht/default.nix
@@ -4,7 +4,7 @@
   fetchzip,
   libGLU,
   libGL,
-  libXrandr,
+  libxrandr,
   libx11,
   libXxf86vm,
   zlib,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libGLU
     libGL
-    libXrandr
+    libxrandr
     libx11
     libXxf86vm
   ]
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 2cb443f97154..9d2cae53e425 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -10,7 +10,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXrandr,
+  libxrandr,
   pkg-config,
   zlib,
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxext
           libxft
           libxinerama
-          libXrandr
+          libxrandr
         ]
     );
 
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 7c147f37e14c..faf928103194 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -21,7 +21,7 @@
   libx11,
   libxaw,
   libxmu,
-  libXrandr,
+  libxrandr,
   libXrender,
   libXt,
   libXxf86vm,
@@ -89,7 +89,7 @@ let
         libx11
         libxaw
         libxmu
-        libXrandr
+        libxrandr
         libXrender
         libXt
         libXxf86vm
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 0ebad4ddc488..067a6777908a 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -27,7 +27,7 @@
   libpciaccess,
   libxcursor,
   libXScrnSaver,
-  libXrandr,
+  libxrandr,
   libXtst,
   fontconfig,
   freetype,
@@ -384,7 +384,7 @@ qtModule (
       xrandr
       libXScrnSaver
       libxcursor
-      libXrandr
+      libxrandr
       libpciaccess
       libXtst
       libxcomposite
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 16c9f4d501a6..0b29cd3b5e4e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -20,7 +20,7 @@
   libpulseaudio,
   pipewire,
   wayland,
-  libXrandr,
+  libxrandr,
   elfutils,
   libunwind,
   orc,
@@ -42,7 +42,7 @@ qtModule {
     pipewire
     alsa-lib
     wayland
-    libXrandr
+    libxrandr
     libva
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [ elfutils ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 58dda899d098..85726285b0b3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -23,7 +23,7 @@
   libpciaccess,
   libxcursor,
   libXScrnSaver,
-  libXrandr,
+  libxrandr,
   libXtst,
   libxshmfence,
   libxi,
@@ -262,7 +262,7 @@ qtModule {
     xrandr
     libXScrnSaver
     libxcursor
-    libXrandr
+    libxrandr
     libpciaccess
     libXtst
     libxcomposite
diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index e6bf450474b1..ec95db2aa769 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
 }:
 
 buildDunePackage rec {
@@ -49,7 +49,7 @@ buildDunePackage rec {
     libxcursor
     libxi
     libxinerama
-    libXrandr
+    libxrandr
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
index 63db43c93cda..71886657bda6 100644
--- a/pkgs/development/python-modules/screeninfo/default.nix
+++ b/pkgs/development/python-modules/screeninfo/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   libx11,
   libxinerama,
-  libXrandr,
+  libxrandr,
   poetry-core,
   pyobjc-framework-Cocoa,
   cython,
@@ -37,7 +37,7 @@ buildPythonPackage rec {
       --replace 'load_library("Xinerama")' 'ctypes.cdll.LoadLibrary("${libxinerama}/lib/libXinerama.so")'
     substituteInPlace screeninfo/enumerators/xrandr.py \
       --replace 'load_library("X11")' 'ctypes.cdll.LoadLibrary("${libx11}/lib/libX11.so")' \
-      --replace 'load_library("Xrandr")' 'ctypes.cdll.LoadLibrary("${libXrandr}/lib/libXrandr.so")'
+      --replace 'load_library("Xrandr")' 'ctypes.cdll.LoadLibrary("${libxrandr}/lib/libXrandr.so")'
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index afad36a1b05d..1c0ff450f7cf 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -15,7 +15,7 @@
   libxfixes,
   libxi,
   libxinerama,
-  libXrandr,
+  libxrandr,
   libXrender,
   makeWrapper,
   openssl,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (self: {
     libxfixes
     libxi
     libxinerama
-    libXrandr
+    libxrandr
     libXrender
     openssl
     udev
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 65f837a59641..06ef1e62adf7 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -36,7 +36,7 @@
   libxi,
   libxinerama,
   libxkbcommon,
-  libXrandr,
+  libxrandr,
   libXrender,
   makeWrapper,
   mbedtls,
@@ -327,7 +327,7 @@ let
                         libxcursor
                         libxext
                         libxi
-                        libXrandr
+                        libxrandr
                         vulkan-loader
                       ]
                       ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -593,7 +593,7 @@ let
             libxfixes
             libxi
             libxinerama
-            libXrandr
+            libxrandr
             libXrender
           ]
           ++ lib.optionals withWayland [
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 6b65e04beba1..d691b7676181 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -14,7 +14,7 @@
   libxcomposite,
   libxdamage,
   libxfixes,
-  libXrandr,
+  libxrandr,
   libgbm,
   libgcc,
   libxkbcommon,
@@ -48,7 +48,7 @@ let
       libxcomposite
       libxdamage
       libxfixes
-      libXrandr
+      libxrandr
       libgbm
       libgcc.lib
       libxkbcommon
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 83d8fc4da270..754acdaf588b 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -13,7 +13,7 @@ nvidia_x11: sha256:
   vulkan-headers,
   gtk3,
   libXv,
-  libXrandr,
+  libxrandr,
   libxext,
   libXxf86vm,
   libvdpau,
@@ -44,7 +44,7 @@ let
     inherit src;
 
     buildInputs = [
-      libXrandr
+      libxrandr
       libxext
     ];
 
@@ -87,7 +87,7 @@ let
 
   runtimeDependencies = [
     libglvnd
-    libXrandr
+    libxrandr
     libXv
   ];
 
@@ -144,7 +144,7 @@ stdenv.mkDerivation {
   buildInputs = [
     jansson
     libXv
-    libXrandr
+    libxrandr
     libxext
     libXxf86vm
     libvdpau
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
index efcb03d1196b..134463a915e2 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -12,7 +12,7 @@
   libx11,
   libXtst,
   libxi,
-  libXrandr,
+  libxrandr,
   libxinerama,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     libx11
     libXtst
     libxi
-    libXrandr
+    libxrandr
     libxinerama
     glibc
     libGL
diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 274dd71f8c08..aab550797ac2 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -27,7 +27,7 @@
   spdlog,
   libxkbcommon,
   glfw,
-  libXrandr,
+  libxrandr,
   x11Support ? true,
   waylandSupport ? true,
   nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform libXNVCtrl,
@@ -196,7 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (x11Support || waylandSupport) libxkbcommon
   ++ lib.optionals mangoappSupport [
     glfw
-    libXrandr
+    libxrandr
   ];
 
   doCheck = true;
diff --git a/pkgs/tools/misc/radeon-profile/default.nix b/pkgs/tools/misc/radeon-profile/default.nix
index f1d2c7470477..5299fde25113 100644
--- a/pkgs/tools/misc/radeon-profile/default.nix
+++ b/pkgs/tools/misc/radeon-profile/default.nix
@@ -6,7 +6,7 @@
   wrapQtAppsHook,
   qtbase,
   qtcharts,
-  libXrandr,
+  libxrandr,
   libdrm,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     qtbase
     qtcharts
-    libXrandr
+    libxrandr
     libdrm
   ];
 
