From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] treewide: rename all references to xorg.libSM to libsm
Date: Sat, 10 Jan 2026 21:52:18 +0000
Message-ID: <478832.patch.0aee8466e4ef@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/0aee8466e4efaa3e1e7dfb166f9bce2a15c04473
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/editors/jetbrains/ides/rider.nix          | 4 ++--
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/emulators/kega-fusion/default.nix         | 4 ++--
 pkgs/applications/emulators/libretro/cores/dolphin.nix      | 3 ++-
 .../applications/graphics/unigine-superposition/default.nix | 6 +++---
 pkgs/applications/misc/avalonia-ilspy/default.nix           | 4 ++--
 pkgs/applications/misc/googleearth-pro/default.nix          | 4 ++--
 pkgs/applications/misc/input-leap/default.nix               | 4 ++--
 pkgs/applications/networking/dropbox/default.nix            | 2 +-
 .../networking/instant-messengers/pidgin/default.nix        | 4 ++--
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/science/math/wolfram-engine/default.nix   | 3 ++-
 pkgs/applications/science/misc/gplates/default.nix          | 4 ++--
 pkgs/applications/window-managers/ion-3/default.nix         | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix         | 4 ++--
 pkgs/by-name/af/afterstep/package.nix                       | 4 ++--
 pkgs/by-name/aj/aja-desktop-software/package.nix            | 2 +-
 pkgs/by-name/al/alttpr-opentracker/package.nix              | 3 ++-
 pkgs/by-name/an/anydesk/package.nix                         | 3 ++-
 pkgs/by-name/at/ataripp/package.nix                         | 4 ++--
 pkgs/by-name/av/avalonia/package.nix                        | 4 ++--
 pkgs/by-name/bo/bolt-launcher/package.nix                   | 3 ++-
 pkgs/by-name/bo/bottles/package.nix                         | 2 +-
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix              | 3 ++-
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix              | 3 ++-
 pkgs/by-name/cl/claws-mail/package.nix                      | 4 ++--
 pkgs/by-name/co/colmap/package.nix                          | 4 ++--
 pkgs/by-name/co/conda/package.nix                           | 3 ++-
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/do/dolphin-emu-primehack/package.nix           | 4 ++--
 pkgs/by-name/dr/dreamchess/package.nix                      | 4 ++--
 pkgs/by-name/ds/dssi/package.nix                            | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/en/enpass/package.nix                          | 3 ++-
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                        | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/freewheeling/package.nix                    | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/ga/galaxy-buds-client/package.nix              | 3 ++-
 pkgs/by-name/ge/gencfsm/package.nix                         | 4 ++--
 pkgs/by-name/gk/gkrellm/package.nix                         | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                            | 3 ++-
 pkgs/by-name/gr/gravit/package.nix                          | 4 ++--
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/ht/hterm/package.nix                           | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/id/ida-free/package.nix                        | 3 ++-
 pkgs/by-name/im/immersed/linux.nix                          | 2 +-
 pkgs/by-name/ki/kingstvis/package.nix                       | 3 ++-
 pkgs/by-name/la/lattice-diamond/package.nix                 | 3 ++-
 pkgs/by-name/li/libxfce4ui/package.nix                      | 4 ++--
 pkgs/by-name/li/lincity/package.nix                         | 4 ++--
 pkgs/by-name/li/lirc/package.nix                            | 4 ++--
 pkgs/by-name/lm/lms/package.nix                             | 4 ++--
 pkgs/by-name/lu/lunacy/package.nix                          | 6 +++---
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/lw/lwm/package.nix                             | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/me/mediainfo-gui/package.nix                   | 4 ++--
 pkgs/by-name/me/megaglest/package.nix                       | 3 ++-
 pkgs/by-name/mu/muse-sounds-manager/package.nix             | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/nc/ncview/package.nix                          | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                        | 3 ++-
 pkgs/by-name/no/notion/package.nix                          | 4 ++--
 pkgs/by-name/ob/obconf/package.nix                          | 4 ++--
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/op/openscad-unstable/package.nix               | 4 ++--
 pkgs/by-name/pi/pinball/package.nix                         | 4 ++--
 pkgs/by-name/pi/pixieditor/package.nix                      | 4 ++--
 pkgs/by-name/pl/plasticscm-client-gui/package.nix           | 2 +-
 pkgs/by-name/pl/plib/package.nix                            | 4 ++--
 pkgs/by-name/po/povray/package.nix                          | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix              | 2 +-
 pkgs/by-name/ri/rigsofrods-bin/package.nix                  | 4 ++--
 pkgs/by-name/ro/robo3t/package.nix                          | 3 ++-
 pkgs/by-name/ro/rox-filer/package.nix                       | 4 ++--
 pkgs/by-name/rp/rpcs3/package.nix                           | 4 ++--
 pkgs/by-name/rt/rtabmap/package.nix                         | 3 ++-
 pkgs/by-name/ru/runescape/package.nix                       | 6 +++---
 pkgs/by-name/ry/ryubing/package.nix                         | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/se/segger-jlink/qt4-bundled.nix                | 3 ++-
 pkgs/by-name/se/segger-ozone/package.nix                    | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sl/slop/package.nix                            | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix       | 4 ++--
 pkgs/by-name/sp/spideroak/package.nix                       | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                           | 3 ++-
 pkgs/by-name/su/superTux/package.nix                        | 4 ++--
 pkgs/by-name/su/supercell-wx/package.nix                    | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/sy/synaesthesia/package.nix                    | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/te/ted/package.nix                             | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                        | 3 ++-
 pkgs/by-name/tk/tkmm/package.nix                            | 4 ++--
 pkgs/by-name/to/torcs/package.nix                           | 4 ++--
 pkgs/by-name/tr/transcribe/package.nix                      | 4 ++--
 pkgs/by-name/un/unityhub/package.nix                        | 2 +-
 pkgs/by-name/v2/v2rayn/package.nix                          | 3 ++-
 pkgs/by-name/vi/viber/package.nix                           | 3 ++-
 pkgs/by-name/vi/vital/package.nix                           | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vl/vlc/package.nix                             | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wa/wasabiwallet/package.nix                    | 3 ++-
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/we/wemeet/package.nix                          | 3 ++-
 pkgs/by-name/wi/widelands/package.nix                       | 4 ++--
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/wt/wtk/package.nix                             | 3 ++-
 pkgs/by-name/wx/wxGTK31/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix                   | 4 ++--
 pkgs/by-name/x1/x11_ssh_askpass/package.nix                 | 3 ++-
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xc/xcircuit/package.nix                        | 3 ++-
 pkgs/by-name/xl/xlogo/package.nix                           | 3 ++-
 pkgs/by-name/xp/xpilot-ng/package.nix                       | 4 ++--
 pkgs/by-name/xs/xspim/package.nix                           | 3 ++-
 pkgs/by-name/xt/xterm/package.nix                           | 3 ++-
 pkgs/by-name/ya/yabasic/package.nix                         | 4 ++--
 pkgs/by-name/zo/zoom/package.nix                            | 3 ++-
 pkgs/desktops/lxqt/obconf-qt/default.nix                    | 4 ++--
 pkgs/desktops/mate/mate-session-manager/default.nix         | 4 ++--
 pkgs/development/embedded/arduino/arduino-core/default.nix  | 3 ++-
 pkgs/development/interpreters/python/conda/default.nix      | 2 +-
 pkgs/development/interpreters/python/manylinux/default.nix  | 2 +-
 pkgs/development/libraries/dbus/default.nix                 | 3 ++-
 pkgs/development/libraries/gstreamer/vaapi/default.nix      | 3 ++-
 pkgs/development/libraries/gtk/3.x.nix                      | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix                      | 3 ++-
 .../libraries/kde-frameworks/kdelibs4support/default.nix    | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix             | 2 +-
 pkgs/development/python-modules/wxpython/4.2.nix            | 4 ++--
 pkgs/development/tools/rgp/default.nix                      | 4 ++--
 pkgs/games/dwarf-fortress/unfuck.nix                        | 4 ++--
 pkgs/games/speed-dreams/default.nix                         | 4 ++--
 pkgs/kde/plasma/plasma-workspace/default.nix                | 3 ++-
 pkgs/os-specific/linux/conky/default.nix                    | 3 ++-
 pkgs/servers/pulseaudio/default.nix                         | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix                       | 3 ++-
 153 files changed, 296 insertions(+), 249 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index cd944d6a516c..0b62876cf5ba 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -70,7 +70,7 @@
   runCommand,
   wayland,
   xkeyboard_config,
-  xorg,
+  libsm,
   libice,
   zlib,
   makeDesktopItem,
@@ -177,7 +177,7 @@ let
             xcbutilimage
             xcbutilcursor
             libice
-            xorg.libSM
+            libsm
             libxkbfile
             libXcomposite
             libXcursor
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 5b97a144745f..770d6330addd 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -11,7 +11,7 @@
   lttng-ust_2_12,
   musl,
   libice,
-  libSM,
+  libsm,
   libX11,
   dotnetCorePackages,
   xorg,
@@ -74,7 +74,7 @@ in
   extraLdPath = lib.optionals (stdenv.hostPlatform.isLinux) [
     # Avalonia dependencies needed for dotMemory
     libice
-    libSM
+    libsm
     libX11
   ];
 
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index ba3395814114..7ea0de1676ae 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -18,7 +18,7 @@
   ruby,
   libX11,
   libXext,
-  libSM,
+  libsm,
   libXpm,
   libXt,
   libXaw,
@@ -177,7 +177,7 @@ stdenv.mkDerivation {
   ]
   # All X related dependencies
   ++ lib.optionals (guiSupport == "gtk2" || guiSupport == "gtk3") [
-    libSM
+    libsm
     libice
     libX11
     libXext
diff --git a/pkgs/applications/emulators/kega-fusion/default.nix b/pkgs/applications/emulators/kega-fusion/default.nix
index c3a9cc999983..fd5ed5924b27 100644
--- a/pkgs/applications/emulators/kega-fusion/default.nix
+++ b/pkgs/applications/emulators/kega-fusion/default.nix
@@ -9,7 +9,7 @@
   glib,
   gtk2,
   alsa-lib,
-  libSM,
+  libsm,
   libX11,
   gdk-pixbuf,
   pango,
@@ -26,7 +26,7 @@ let
     glib
     gtk2
     alsa-lib
-    libSM
+    libsm
     libX11
     gdk-pixbuf
     pango
diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index c19d14b3dc9a..405104913a6e 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -14,6 +14,7 @@
   sfml,
   udev,
   xorg,
+  libsm,
   libpthread-stubs,
   libxcb,
 }:
@@ -42,7 +43,7 @@ mkLibretroCore {
     pcre
     sfml
     udev
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXext
     xorg.libXi
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 1bcb016858cb..33930d43ec66 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -9,7 +9,7 @@
   qtquickcontrols2,
   libXinerama,
   libxcb,
-  libSM,
+  libsm,
   libXi,
   libglvnd,
   libXext,
@@ -55,7 +55,7 @@ let
       qtquickcontrols2
       libXinerama
       libxcb
-      libSM
+      libsm
       libXi
       libglvnd
       libXext
@@ -112,7 +112,7 @@ buildFHSEnv {
     qtquickcontrols2
     libXinerama
     libxcb
-    libSM
+    libsm
     libXi
     libglvnd
     libXext
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 7dfe5b49d1c8..be52ef6a3a82 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -6,7 +6,7 @@
   dotnetCorePackages,
   libX11,
   libice,
-  libSM,
+  libsm,
   libXi,
   libXcursor,
   libXext,
@@ -61,7 +61,7 @@ buildDotnetModule rec {
     # Avalonia UI
     libX11
     libice
-    libSM
+    libsm
     libXi
     libXcursor
     libXext
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 5684d80f6e47..c6b3cc1c4b6f 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -7,7 +7,7 @@
   glib,
   libGL,
   libGLU,
-  libSM,
+  libsm,
 
   libXcomposite,
   libXi,
@@ -63,7 +63,7 @@ mkDerivation rec {
     gst_all_1.gstreamer
     libGL
     libGLU
-    libSM
+    libsm
     libX11
     libXcomposite
     libXi
diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index aca07f58f36f..993428c0436c 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -9,7 +9,7 @@
   avahi,
   curl,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXdmcp,
   libXext,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libXdmcp
     libice
-    libSM
+    libsm
   ]
   ++ lib.optionals withLibei [
     libei
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 0836b759f30f..5d837e4305e1 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -57,7 +57,7 @@ buildFHSEnv {
   targetPkgs =
     pkgs: with pkgs; [
       libice
-      xorg.libSM
+      libsm
       xorg.libX11
       xorg.libXcomposite
       xorg.libXdamage
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index bfda3edd76c7..9d4903adc988 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -17,7 +17,7 @@
   intltool,
   lib,
   libice,
-  libSM,
+  libsm,
   libXScrnSaver,
   libXext,
   libgcrypt,
@@ -75,7 +75,7 @@ let
         gst_all_1.gst-plugins-good
         gst_all_1.gstreamer
         libice
-        libSM
+        libsm
         libXScrnSaver
         libXext
         libgnt
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 3dca39a4d274..6e40d96ca33e 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -14,7 +14,7 @@
   libXext,
   libXdamage,
   libXtst,
-  libSM,
+  libsm,
   libXfixes,
   coreutils,
   wrapQtAppsHook,
@@ -132,7 +132,7 @@ mkDerivation rec {
         libXext
         libXdamage
         libXtst
-        libSM
+        libsm
         libXfixes
         dbus
         icu63
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index f1986c17d31e..ae2c494baf0a 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libsm,
   libice,
   libxcb,
   zlib,
@@ -76,7 +77,7 @@ stdenv.mkDerivation rec {
     xorg.libXfixes
     xorg.libXrandr
     libice
-    xorg.libSM
+    libsm
   ];
 
   # some bundled libs are found through LD_LIBRARY_PATH
diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
index 435ed3f28a44..353600b8cc90 100644
--- a/pkgs/applications/science/misc/gplates/default.nix
+++ b/pkgs/applications/science/misc/gplates/default.nix
@@ -13,7 +13,7 @@
   gmp,
   libGL,
   libGLU,
-  libSM,
+  libsm,
   mpfr,
   proj,
   python3,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     libGL
     libGLU
-    libSM
+    libsm
     mpfr
     proj
     python
diff --git a/pkgs/applications/window-managers/ion-3/default.nix b/pkgs/applications/window-managers/ion-3/default.nix
index d8f63d6d4ae7..098f7d4c3e62 100644
--- a/pkgs/applications/window-managers/ion-3/default.nix
+++ b/pkgs/applications/window-managers/ion-3/default.nix
@@ -6,7 +6,7 @@
   gettext,
   groff,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXext,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libice
-    libSM
+    libsm
     libX11
     libXext
     lua
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 24da058db2c7..f21a1972829c 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -166,7 +166,7 @@ rec {
         xorg.libXScrnSaver
         xorg.libXxf86vm
         xorg.libXi
-        xorg.libSM
+        libsm
         libice
         freetype
         curlWithGnuTls
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 40aab3e1aab5..8728631bf4e1 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -4,7 +4,7 @@
   fontconfig,
   lib,
   libice,
-  libSM,
+  libsm,
   libX11,
   stdenv,
   writeText,
@@ -57,7 +57,7 @@
         setupHook = writeText "setupHook.sh" ''
           prependToVar dotnetRuntimeDeps \
             "${lib.getLib libice}" \
-            "${lib.getLib libSM}" \
+            "${lib.getLib libsm}" \
             "${lib.getLib libX11}"
         '';
       }
diff --git a/pkgs/by-name/af/afterstep/package.nix b/pkgs/by-name/af/afterstep/package.nix
index e55a522f9e4b..00ae8ad486c2 100644
--- a/pkgs/by-name/af/afterstep/package.nix
+++ b/pkgs/by-name/af/afterstep/package.nix
@@ -7,7 +7,7 @@
   fltk13,
   gtk2,
   libice,
-  libSM,
+  libsm,
   libtiff,
   pkg-config,
 }:
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     fltk13
     gtk2
     libice
-    libSM
+    libsm
     libtiff
   ];
 
diff --git a/pkgs/by-name/aj/aja-desktop-software/package.nix b/pkgs/by-name/aj/aja-desktop-software/package.nix
index 5bdb5d2c7272..b14d5c4541a9 100644
--- a/pkgs/by-name/aj/aja-desktop-software/package.nix
+++ b/pkgs/by-name/aj/aja-desktop-software/package.nix
@@ -85,7 +85,7 @@ buildFHSEnv {
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
-      xorg.libSM
+      libsm
       libice
       libxkbcommon
       dbus
diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
index 9e8bf8bb9a01..9bea95936570 100644
--- a/pkgs/by-name/al/alttpr-opentracker/package.nix
+++ b/pkgs/by-name/al/alttpr-opentracker/package.nix
@@ -14,6 +14,7 @@
   openssl,
   xinput,
   xorg,
+  libsm,
   libice,
 }:
 buildDotnetModule rec {
@@ -54,7 +55,7 @@ buildDotnetModule rec {
     openssl
     xinput
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXi
   ];
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 631d982c6ff6..ba5ade0e1ef4 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libsm,
   libice,
   libxkbfile,
   libxcb,
@@ -78,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXtst
     xorg.libXt
     libice
-    xorg.libSM
+    libsm
     xorg.libXrender
   ];
 
diff --git a/pkgs/by-name/at/ataripp/package.nix b/pkgs/by-name/at/ataripp/package.nix
index c53506f92eb8..d31bb3b4f897 100644
--- a/pkgs/by-name/at/ataripp/package.nix
+++ b/pkgs/by-name/at/ataripp/package.nix
@@ -6,7 +6,7 @@
   fetchurl,
   gcc-unwrapped,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXext,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     gcc-unwrapped
     libice
-    libSM
+    libsm
     libX11
     libXext
   ];
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index c9398f95e27c..753555b79758 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   lib,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXcursor,
   libXext,
@@ -80,7 +80,7 @@ stdenvNoCC.mkDerivation (
         substituteInPlace src/Avalonia.X11/ICELib.cs \
           --replace-fail '"libICE.so.6"' '"${lib.getLib libice}/lib/libICE.so.6"'
         substituteInPlace src/Avalonia.X11/SMLib.cs \
-          --replace-fail '"libSM.so.6"' '"${lib.getLib libSM}/lib/libSM.so.6"'
+          --replace-fail '"libSM.so.6"' '"${lib.getLib libsm}/lib/libSM.so.6"'
         substituteInPlace src/Avalonia.X11/XLib.cs \
           --replace-fail '"libX11.so.6"' '"${lib.getLib libX11}/lib/libX11.so.6"' \
           --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index a8adc6654169..33e8a2fb141a 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -10,6 +10,7 @@
   cef-binary,
   luajit,
   xorg,
+  libsm,
   libxcb,
   libgbm,
   glib,
@@ -111,7 +112,7 @@ buildFHSEnv {
     pkgs:
     [ bolt ]
     ++ (with pkgs; [
-      xorg.libSM
+      libsm
       xorg.libXxf86vm
       xorg.libX11
       xorg.libXi
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 453d34509731..f9449bbd4677 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -29,7 +29,7 @@ let
         xorgDeps =
           pkgs: with pkgs; [
             libpthread-stubs
-            xorg.libSM
+            libsm
             xorg.libX11
             xorg.libXaw
             libxcb
diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 9fb25b74cccd..f77217eff972 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -20,6 +20,7 @@
   nspr,
   nss,
   xorg,
+  libsm,
   libice,
   buildFHSEnv,
   copyDesktopItems,
@@ -67,7 +68,7 @@ let
       nspr
       nss
       libice
-      xorg.libSM
+      libsm
       xorg.libX11
       xorg.libXScrnSaver
     ];
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index f2d9a0ce7e8b..eccd402e5885 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libsm,
   libice,
   libxcb,
   buildFHSEnv,
@@ -80,7 +81,7 @@ let
       nss
       wayland
       libice
-      xorg.libSM
+      libsm
       xorg.libX11
       xorg.libXScrnSaver
       xorg.libXcomposite
diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index c3ce6862c281..dcd0e50bf22f 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -24,7 +24,7 @@
 
   # Arguments to include external libraries
   enableLibSM ? true,
-  xorg,
+  libsm,
   enableGnuTLS ? true,
   gnutls,
   enableEnchant ? enableSpellcheck,
@@ -179,7 +179,7 @@ let
     {
       flags = [ "libsm" ];
       enabled = enableLibSM;
-      deps = [ xorg.libSM ];
+      deps = [ libsm ];
     }
     {
       flags = [ "litehtml_viewer-plugin" ];
diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index 27ed6edf3f53..2c3c7289cc11 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -21,7 +21,7 @@
   config,
   stdenv,
   qt5,
-  xorg,
+  libsm,
   cudaSupport ? config.cudaSupport,
   cudaCapabilities ? cudaPackages.flags.cudaCapabilities,
   cudaPackages,
@@ -105,7 +105,7 @@ stdenv'.mkDerivation {
     cgal
     gmp
     mpfr
-    xorg.libSM
+    libsm
   ]
   ++ depsAlsoForPycolmap;
 
diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 649a88c2f8fa..9a00e3cbd1a4 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libGL,
   xorg,
+  libsm,
   libice,
   zlib,
   # Conda installs its packages and environments under this directory
@@ -16,7 +17,7 @@
   # Conda manages most pkgs itself, but expects a few to be on the system.
   condaDeps ? [
     stdenv.cc
-    xorg.libSM
+    libsm
     libice
     xorg.libX11
     xorg.libXau
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index b30e58b71ff6..3e78a8a426b9 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libsm,
   libice,
   libxcb,
   buildFHSEnv,
@@ -224,7 +225,7 @@ buildFHSEnv {
       udev
       xdg-utils # xdg-open needed to open URLs
       libice
-      xorg.libSM
+      libsm
       xorg.libX11
       xorg.libXcomposite
       xorg.libXcursor
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 38a7561b3986..a15859c43049 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -16,7 +16,7 @@
   gettext,
   libGL,
   libGLU,
-  libSM,
+  libsm,
   libXdmcp,
   libXext,
   libXinerama,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     libGL
     libGLU
-    libSM
+    libsm
     libXdmcp
     libXext
     libXinerama
diff --git a/pkgs/by-name/dr/dreamchess/package.nix b/pkgs/by-name/dr/dreamchess/package.nix
index fe0390f290c0..e4e73228a4a5 100644
--- a/pkgs/by-name/dr/dreamchess/package.nix
+++ b/pkgs/by-name/dr/dreamchess/package.nix
@@ -13,7 +13,7 @@
   expat,
   glew,
   freetype,
-  libSM,
+  libsm,
   libXext,
   libGL,
   libGLU,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     glew
     freetype
-    libSM
+    libsm
     libXext
     libGL
     libGLU
diff --git a/pkgs/by-name/ds/dssi/package.nix b/pkgs/by-name/ds/dssi/package.nix
index 4bac543c8eec..8c6f694f1050 100644
--- a/pkgs/by-name/ds/dssi/package.nix
+++ b/pkgs/by-name/ds/dssi/package.nix
@@ -8,7 +8,7 @@
   alsa-lib,
   libX11,
   libsndfile,
-  libSM,
+  libsm,
   libsamplerate,
   libtool,
   autoconf,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libX11
     libsndfile
-    libSM
+    libsm
     libsamplerate
     libtool
     xorgproto
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 12320c6b52e8..1657e3f23923 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   freetype,
   imlib2,
-  libSM,
+  libsm,
   libXcomposite,
   libXdamage,
   libXext,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     freetype
     imlib2
-    libSM
+    libsm
     libXcomposite
     libXdamage
     libXext
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index 5fafee0be990..d0d4665cd3b4 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   dpkg,
   xorg,
+  libsm,
   libice,
   libxcb,
   glib,
@@ -54,7 +55,7 @@ let
     dbus
     xorg.libX11
     xorg.libXi
-    xorg.libSM
+    libsm
     libice
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index d5e759ca5cd8..8c4f315ce370 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -14,7 +14,7 @@
   libXmu,
   libXext,
   libXt,
-  libSM,
+  libsm,
   libice,
   libpng,
   pkg-config,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXmu
     libXext
     libXt
-    libSM
+    libsm
     libice
     libpng
     gettext
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 0002806348de..86c41424391a 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   libGL,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXcursor,
   libXext,
@@ -244,7 +244,7 @@ let
         alsa-lib
         libGL
         libice
-        libSM
+        libsm
         libX11
         libXcursor
         libXext
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index ef57ce12185b..c368c973526b 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -11,7 +11,7 @@
   libjpeg,
   openal,
   plib,
-  libSM,
+  libsm,
   libunwind,
   libX11,
   xorgproto,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     openal
     openscenegraph
     plib
-    libSM
+    libsm
     libunwind
     libX11
     xorgproto
diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
index 7d5c1f84ffa2..16d6e3104982 100644
--- a/pkgs/by-name/fr/freewheeling/package.nix
+++ b/pkgs/by-name/fr/freewheeling/package.nix
@@ -13,7 +13,7 @@
   alsa-lib,
   libjack2,
   libvorbis,
-  libSM,
+  libsm,
   libsndfile,
   libogg,
   libX11,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libsndfile
     libogg
-    libSM
+    libsm
     libX11
     nettle
   ];
diff --git a/pkgs/by-name/fr/fricas/package.nix b/pkgs/by-name/fr/fricas/package.nix
index 7e4c5f219f4a..fd9b892f2129 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -6,7 +6,7 @@
   libX11,
   libXpm,
   libice,
-  libSM,
+  libsm,
   libXt,
   libXau,
   libXdmcp,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libX11
     libXpm
     libice
-    libSM
+    libsm
     libXt
     libXau
     libXdmcp
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 887001e5be72..41b13cffc17a 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -7,7 +7,7 @@
   fontconfig,
   freetype,
   fribidi,
-  libSM,
+  libsm,
   libX11,
   libXcursor,
   libXft,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     fribidi
-    libSM
+    libsm
     libX11
     libXcursor
     libXft
diff --git a/pkgs/by-name/ga/galaxy-buds-client/package.nix b/pkgs/by-name/ga/galaxy-buds-client/package.nix
index b3d50bfe298a..413aac0b7ae1 100644
--- a/pkgs/by-name/ga/galaxy-buds-client/package.nix
+++ b/pkgs/by-name/ga/galaxy-buds-client/package.nix
@@ -8,6 +8,7 @@
   glib,
   libglvnd,
   xorg,
+  libsm,
   libice,
   makeWrapper,
   makeDesktopItem,
@@ -46,7 +47,7 @@ buildDotnetModule rec {
 
   runtimeDeps = [
     libglvnd
-    xorg.libSM
+    libsm
     libice
     xorg.libX11
   ];
diff --git a/pkgs/by-name/ge/gencfsm/package.nix b/pkgs/by-name/ge/gencfsm/package.nix
index d5673d048953..89bd43c7cd80 100644
--- a/pkgs/by-name/ge/gencfsm/package.nix
+++ b/pkgs/by-name/ge/gencfsm/package.nix
@@ -14,7 +14,7 @@
   gtk3,
   vala,
   wrapGAppsHook3,
-  xorg,
+  libsm,
   libice,
   gobject-introspection,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     encfs
     gtk3
     libgee
-    xorg.libSM
+    libsm
     libice
     libsecret
   ];
diff --git a/pkgs/by-name/gk/gkrellm/package.nix b/pkgs/by-name/gk/gkrellm/package.nix
index 90d6d3f80241..806d99f17a1d 100644
--- a/pkgs/by-name/gk/gkrellm/package.nix
+++ b/pkgs/by-name/gk/gkrellm/package.nix
@@ -7,7 +7,7 @@
   glib,
   gtk2,
   libX11,
-  libSM,
+  libsm,
   libice,
   which,
   copyDesktopItems,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk2
     libX11
-    libSM
+    libsm
     libice
   ];
 
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index e138069997e6..d3bbf6b3aa88 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libGLU,
   xorg,
+  libsm,
   libice,
   opencascade-occt,
   llvmPackages,
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXft
     xorg.libXinerama
     xorg.libX11
-    xorg.libSM
+    libsm
     libice
   ]
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
index 7286cd91b2ad..7b326a2c0963 100644
--- a/pkgs/by-name/gr/gravit/package.nix
+++ b/pkgs/by-name/gr/gravit/package.nix
@@ -6,7 +6,7 @@
   SDL,
   SDL_ttf,
   SDL_image,
-  libSM,
+  libsm,
   libice,
   libGLU,
   libGL,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     SDL_image
     lua5
     libpng
-    libSM
+    libsm
     libice
   ];
 
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 4720254b72f1..6dfefb5373c3 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -43,7 +43,7 @@ buildFHSEnv {
       numactl # needed by hfs ocl backend
       zstd # needed from 20.0
       libice
-      xorg.libSM
+      libsm
       xorg.libXmu
       xorg.libXi
       xorg.libXt
diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
index 7b66584be0fd..bbd8e1d918a2 100644
--- a/pkgs/by-name/ht/hterm/package.nix
+++ b/pkgs/by-name/ht/hterm/package.nix
@@ -8,7 +8,7 @@
   expat,
   fontconfig,
   gtk2,
-  xorg,
+  libsm,
   autoPatchelfHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     expat
     fontconfig.lib
     gtk2
-    xorg.libSM
+    libsm
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 458d252e6ea1..a257561c9ed0 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   libX11,
   zlib,
-  libSM,
+  libsm,
   libice,
   libXext,
   freetype,
@@ -36,7 +36,7 @@ let
   rpath = lib.makeLibraryPath [
     libX11
     zlib
-    libSM
+    libsm
     libice
     libXext
     freetype
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index eeda9782f253..a3a1bfae3d96 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -9,7 +9,7 @@
   libice,
   libGLU,
   libGL,
-  libSM,
+  libsm,
   libXext,
   glibc,
   lua,
@@ -28,7 +28,7 @@ let
     libice
     libGLU
     libGL
-    libSM
+    libsm
     libXext
     glibc
     lua
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 4dd38d283a4a..6e4063d52241 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -15,7 +15,7 @@
   glib,
   imlib2,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXcomposite,
   libXdamage,
@@ -72,7 +72,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     glib
     imlib2
     libice
-    libSM
+    libsm
     libX11
     libXcomposite
     libXdamage
diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index fdd9cfdbab76..139e02eab792 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -18,6 +18,7 @@
   openssl,
   stdenv,
   xorg,
+  libsm,
   libice,
   libxcb,
   zlib,
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     openssl
     stdenv.cc.cc
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXau
     libxcb
diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
index dda4ed55adae..8f9ad458f1ae 100644
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -39,7 +39,7 @@ appimageTools.wrapAppImage {
       zlib
       libp11
       xorg.libX11
-      xorg.libSM
+      libsm
     ];
 
   multiArch = true;
diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 51f1283afa5d..6ddca92bec3c 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -9,6 +9,7 @@
   libGL,
   xkeyboard_config,
   xorg,
+  libsm,
   libice,
   libxcb,
   zlib,
@@ -34,7 +35,7 @@ buildFHSEnv {
     libGL
     xkeyboard_config
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXext
     xorg.libXi
diff --git a/pkgs/by-name/la/lattice-diamond/package.nix b/pkgs/by-name/la/lattice-diamond/package.nix
index cd952174e386..442b3972d3f1 100644
--- a/pkgs/by-name/la/lattice-diamond/package.nix
+++ b/pkgs/by-name/la/lattice-diamond/package.nix
@@ -11,6 +11,7 @@
   freetype,
   fontconfig,
   xorg,
+  libsm,
   libice,
   libusb-compat-0_1,
   coreutils,
@@ -124,7 +125,7 @@ stdenv.mkDerivation {
     zlib
     freetype
     fontconfig
-    xorg.libSM
+    libsm
     libice
     xorg.libXrender
     xorg.libXext
diff --git a/pkgs/by-name/li/libxfce4ui/package.nix b/pkgs/by-name/li/libxfce4ui/package.nix
index d2d56098adee..0a580612e1a0 100644
--- a/pkgs/by-name/li/libxfce4ui/package.nix
+++ b/pkgs/by-name/li/libxfce4ui/package.nix
@@ -8,7 +8,7 @@
   xfce4-dev-tools,
   wrapGAppsHook3,
   libice,
-  libSM,
+  libsm,
   libepoxy,
   libgtop,
   libgudev,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libice
-    libSM
+    libsm
     libepoxy
     libgtop
     libgudev
diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index 0f08808016a5..afa960ffe20c 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -8,7 +8,7 @@
   libXext,
   xorgproto,
   libice,
-  libSM,
+  libsm,
   libpng12,
   zlib,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libice
     libpng12
-    libSM
+    libsm
     libX11
     libXext
     xorgproto
diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index 58f9a092e701..0b92ac4d0867 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -15,7 +15,7 @@
   libusb-compat-0_1,
   libftdi1,
   libice,
-  libSM,
+  libsm,
   libX11,
 }:
 
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libusb-compat-0_1
     libftdi1
     libice
-    libSM
+    libsm
     libX11
   ];
 
diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index ba3a11d6733a..3b842190af77 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -13,7 +13,7 @@
   graphicsmagick,
   ffmpeg,
   zlib,
-  libSM,
+  libsm,
   libice,
   stb,
   openssl,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     graphicsmagick
     ffmpeg
     zlib
-    libSM
+    libsm
     libice
     stb
     openssl
diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
index 00f9bbc913d0..231d32a5f13a 100644
--- a/pkgs/by-name/lu/lunacy/package.nix
+++ b/pkgs/by-name/lu/lunacy/package.nix
@@ -11,7 +11,7 @@
   lttng-ust,
   icu,
   libice,
-  libSM,
+  libsm,
   libXcursor,
   openssl,
   imagemagick,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Runtime deps
     libice
-    libSM
+    libsm
     libX11
     libXcursor
   ];
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   # will add to the RPATH of executable only
   runtimeDependencies = [
     libice
-    libSM
+    libsm
     libX11
     libXcursor
   ];
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 9ccb04c0c224..9d66d86f6e04 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -36,7 +36,7 @@ let
       xorg.libXdmcp
       xorg.libXxf86vm
       xorg.libXinerama
-      xorg.libSM
+      libsm
       xorg.libXv
       xorg.libXaw
       xorg.libXi
diff --git a/pkgs/by-name/lw/lwm/package.nix b/pkgs/by-name/lw/lwm/package.nix
index 35419f104a72..2bc924986e46 100644
--- a/pkgs/by-name/lw/lwm/package.nix
+++ b/pkgs/by-name/lw/lwm/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   imake,
   libX11,
-  libSM,
+  libsm,
   libXext,
   libice,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libX11
-    libSM
+    libsm
     libXext
     libice
   ];
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 6a280559af06..6ecd6354f3c9 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libsm,
   libice,
   libxcb,
   zlib,
@@ -118,7 +119,7 @@ stdenv.mkDerivation {
     xcbutilkeysyms
     xkeyboard_config
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXScrnSaver
     xorg.libXcomposite
diff --git a/pkgs/by-name/me/mediainfo-gui/package.nix b/pkgs/by-name/me/mediainfo-gui/package.nix
index 860d44195592..878c491e45ee 100644
--- a/pkgs/by-name/me/mediainfo-gui/package.nix
+++ b/pkgs/by-name/me/mediainfo-gui/package.nix
@@ -7,7 +7,7 @@
   libmediainfo,
   wxGTK32,
   desktop-file-utils,
-  libSM,
+  libsm,
   imagemagick,
   wrapGAppsHook3,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libmediainfo
     wxGTK32
     desktop-file-utils
-    libSM
+    libsm
     imagemagick
   ];
 
diff --git a/pkgs/by-name/me/megaglest/package.nix b/pkgs/by-name/me/megaglest/package.nix
index 53ad3ba03d65..724cbe49bbe0 100644
--- a/pkgs/by-name/me/megaglest/package.nix
+++ b/pkgs/by-name/me/megaglest/package.nix
@@ -22,6 +22,7 @@
   fontconfig,
   freetype,
   xorg,
+  libsm,
   libice,
   makeWrapper,
   bash,
@@ -38,7 +39,7 @@ let
     name = "megaglest-lib-env";
     paths = [
       SDL2
-      xorg.libSM
+      libsm
       libice
       xorg.libX11
       xorg.libXext
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 6e8c13901c03..c99e4a7ca42d 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -11,7 +11,7 @@
   libXi,
   libXrandr,
   libice,
-  libSM,
+  libsm,
   openssl,
   unzip,
   xdg-utils,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libXi
     libXrandr
     libice
-    libSM
+    libsm
     openssl
   ];
 
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 7e4936322523..c97038436652 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -49,7 +49,7 @@
   pipewire,
   libgudev,
   libwacom,
-  libSM,
+  libsm,
   xwayland,
   mesa-gl-headers,
   meson,
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     libinput
     libstartup_notification
     libwacom
-    libSM
+    libsm
     colord
     lcms2
     pango
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 87fecd91e4d9..4d88baa3337c 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -47,7 +47,7 @@
   pipewire,
   libgudev,
   libwacom,
-  libSM,
+  libsm,
   xwayland,
   mesa-gl-headers,
   meson,
@@ -138,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     libinput
     libstartup_notification
     libwacom
-    libSM
+    libsm
     colord
     lcms2
     pango
diff --git a/pkgs/by-name/nc/ncview/package.nix b/pkgs/by-name/nc/ncview/package.nix
index 84f7703a7342..5a3eb8df7b78 100644
--- a/pkgs/by-name/nc/ncview/package.nix
+++ b/pkgs/by-name/nc/ncview/package.nix
@@ -7,6 +7,7 @@
   udunits,
   netcdf,
   xorg,
+  libsm,
   libice,
 }:
 
@@ -31,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     netcdf
     udunits
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXaw
     xorg.libXt
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index f806522f5abf..beb844328bc7 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libsm,
   libice,
   libxshmfence,
   libxcb,
@@ -74,7 +75,7 @@ let
     stdenv.cc.cc
     systemd
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     libxcb
     xorg.libXcomposite
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index 7d52d18312b3..75e7bbd428fd 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   gettext,
   groff,
-  libSM,
+  libsm,
   libX11,
   libXext,
   libXft,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fontconfig
-    libSM
+    libsm
     libX11
     libXext
     libXft
diff --git a/pkgs/by-name/ob/obconf/package.nix b/pkgs/by-name/ob/obconf/package.nix
index e35e4d2fc7f1..48e02703fbc6 100644
--- a/pkgs/by-name/ob/obconf/package.nix
+++ b/pkgs/by-name/ob/obconf/package.nix
@@ -7,7 +7,7 @@
   wrapGAppsHook3,
   gtk3,
   imlib2,
-  libSM,
+  libsm,
   libstartup_notification,
   libxml2,
   openbox,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     imlib2
-    libSM
+    libsm
     libstartup_notification
     libxml2
     openbox
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 33ff1e60087b..baf37bdccac3 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -12,7 +12,7 @@
   libXau,
   libXrandr,
   libice,
-  libSM,
+  libsm,
   imlib2,
   pango,
   libstartup_notification,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     libXau
     libXrandr
     libice
-    libSM
+    libsm
     libstartup_notification
     python3
   ];
diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 2aa68b7e6f07..48d47c9c87c0 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -26,7 +26,7 @@
   lib3mf,
   libGLU,
   libice,
-  libSM,
+  libsm,
   libsForQt5,
   libspnav,
   libzip,
@@ -108,7 +108,7 @@ clangStdenv.mkDerivation rec {
     ++ lib.optionals clangStdenv.hostPlatform.isLinux [
       xorg.libXdmcp
       libice
-      libSM
+      libsm
       wayland
       wayland-protocols
       qtwayland
diff --git a/pkgs/by-name/pi/pinball/package.nix b/pkgs/by-name/pi/pinball/package.nix
index 58a4618543a4..a92b3c0951cb 100644
--- a/pkgs/by-name/pi/pinball/package.nix
+++ b/pkgs/by-name/pi/pinball/package.nix
@@ -9,7 +9,7 @@
   SDL2,
   SDL2_image,
   SDL2_mixer,
-  xorg,
+  libsm,
 }:
 
 stdenv.mkDerivation {
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     SDL2
     SDL2_image
     SDL2_mixer
-    xorg.libSM
+    libsm
   ];
   strictDeps = true;
 
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 162f1d45bdf5..1a48c79d4fc2 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -15,7 +15,7 @@
   libGL,
   libX11,
   libice,
-  libSM,
+  libsm,
   libXi,
   libXcursor,
   libXext,
@@ -104,7 +104,7 @@ buildDotnetModule (finalAttrs: {
     libGL
     libX11
     libice
-    libSM
+    libsm
     libXi
     libXcursor
     libXext
diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
index f45e900dd507..2ed9184ed93c 100644
--- a/pkgs/by-name/pl/plasticscm-client-gui/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
@@ -51,7 +51,7 @@ buildFHSEnv {
       # Undocumented dependencies discovered from testing
       gtk3
       libice
-      xorg.libSM
+      libsm
       xorg.libX11
       xorg.libXcursor
       xorg.libXi
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index 50c113b5466e..f3de73546b5c 100644
--- a/pkgs/by-name/pl/plib/package.nix
+++ b/pkgs/by-name/pl/plib/package.nix
@@ -8,7 +8,7 @@
   libglut,
   SDL,
   libXi,
-  libSM,
+  libsm,
   libXmu,
   libXext,
   libX11,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
 
     # The following libs ought to be propagated build inputs of Mesa.
     libXi
-    libSM
+    libsm
     libXmu
     libXext
     libX11
diff --git a/pkgs/by-name/po/povray/package.nix b/pkgs/by-name/po/povray/package.nix
index 81db08e5dfaf..dd99c2ef343f 100644
--- a/pkgs/by-name/po/povray/package.nix
+++ b/pkgs/by-name/po/povray/package.nix
@@ -8,7 +8,7 @@
   zlib,
   libX11,
   libice,
-  libSM,
+  libsm,
   libpng,
   libjpeg,
   libtiff,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     libX11
     libice
-    libSM
+    libsm
     libpng
     libjpeg
     libtiff
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 09e90617dfab..4fbac5d0fdad 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -51,7 +51,7 @@ buildFHSEnv rec {
       # quartus requirements
       glib
       libice
-      xorg.libSM
+      libsm
       xorg.libXau
       xorg.libXdmcp
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/ri/rigsofrods-bin/package.nix b/pkgs/by-name/ri/rigsofrods-bin/package.nix
index ad478d3adc8e..bae73c216e5f 100644
--- a/pkgs/by-name/ri/rigsofrods-bin/package.nix
+++ b/pkgs/by-name/ri/rigsofrods-bin/package.nix
@@ -7,7 +7,7 @@
   unzip,
   libGL,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXrandr,
   zlib,
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libGL
     libice
-    libSM
+    libsm
     libX11
     libXrandr
     stdenv.cc.cc
diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index 8d1c1392ba17..a2c4c4128e08 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -6,6 +6,7 @@
   zlib,
   glib,
   xorg,
+  libsm,
   libice,
   libxcb,
   dbus,
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     libxcb
     xorg.libXrender
     xorg.libX11
-    xorg.libSM
+    libsm
     libice
     xorg.libXext
     dbus
diff --git a/pkgs/by-name/ro/rox-filer/package.nix b/pkgs/by-name/ro/rox-filer/package.nix
index e79eaa30b111..d9d4c31bdc25 100644
--- a/pkgs/by-name/ro/rox-filer/package.nix
+++ b/pkgs/by-name/ro/rox-filer/package.nix
@@ -7,7 +7,7 @@
   wrapGAppsHook3,
   libxml2,
   gtk2,
-  libSM,
+  libsm,
   shared-mime-info,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libxml2
     gtk2
     shared-mime-info
-    libSM
+    libsm
   ];
   NIX_LDFLAGS = "-lm";
   NIX_CFLAGS_COMPILE = " -fpermissive";
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 850b25968ca2..84bfdbd90c60 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -13,7 +13,7 @@
   vulkan-headers,
   vulkan-loader,
   libpng,
-  libSM,
+  libsm,
   ffmpeg_7,
   libevdev,
   libusb1,
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     sdl3
     flatbuffers
     llvm_18
-    libSM
+    libsm
     opencv.cxxdev
     cubeb
     miniupnpc
diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 271a3f687588..4c205c33eb16 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -15,6 +15,7 @@
   pcl,
   liblapack,
   xorg,
+  libsm,
   libice,
   libusb1,
   yaml-cpp,
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     opencv.cxxdev
     pcl'
     liblapack
-    xorg.libSM
+    libsm
     libice
     xorg.libXt
 
diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index 16aaec3a34a7..cd7f54835517 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -12,7 +12,7 @@
   gtk2-x11,
   libGL,
   libpulseaudio,
-  libSM,
+  libsm,
   libXxf86vm,
   libX11,
   openssl_1_1,
@@ -49,7 +49,7 @@ let
       glib
       glibc
       gtk2-x11
-      libSM
+      libsm
       libXxf86vm
       libX11
       openssl_1_1
@@ -124,7 +124,7 @@ buildFHSEnv {
     gtk2-x11
     libGL
     libpulseaudio
-    libSM
+    libsm
     libXxf86vm
     libX11
     openssl_1_1
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index b3be306bb59b..b386c9aad439 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -18,7 +18,7 @@
   glew,
   libGL,
   libice,
-  libSM,
+  libsm,
   libXcursor,
   libXext,
   libXi,
@@ -71,7 +71,7 @@ buildDotnetModule rec {
     # Avalonia UI
     glew
     libice
-    libSM
+    libsm
     libXcursor
     libXext
     libXi
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index af64ab3e6b38..1f4345a520be 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -12,7 +12,7 @@
   fetchurl,
   unzip,
   glib,
-  libSM,
+  libsm,
   libice,
   gtk2,
   libXext,
@@ -40,7 +40,7 @@ let
 
   libPath = lib.makeLibraryPath [
     glib
-    libSM
+    libsm
     libice
     gtk2
     libXext
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index aea2e4df068b..9f75c6fc2b0e 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -7,7 +7,7 @@
   gettext,
   gtk2-x11,
   libice,
-  libSM,
+  libsm,
   libxcrypt,
   libXinerama,
   libXrandr,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf-xlib
     gtk2-x11
     libice
-    libSM
+    libsm
     libxcrypt
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
index 0c24c7e340c2..07ce00728f32 100644
--- a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
+++ b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   fontconfig,
   xorg,
+  libsm,
   libice,
 }:
 
@@ -23,7 +24,7 @@ stdenv.mkDerivation {
     xorg.libXrandr
     xorg.libXfixes
     xorg.libXcursor
-    xorg.libSM
+    libsm
     libice
     xorg.libX11
   ];
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index 877ca6f287b1..3729a8b5478a 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -7,7 +7,7 @@
   fontconfig,
   freetype,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXcursor,
   libXfixes,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libice
-    libSM
+    libsm
     libX11
     libXcursor
     libXfixes
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 3538969a1588..11c9b22105f5 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -9,7 +9,7 @@
   libXext,
   libXi,
   libice,
-  libSM,
+  libsm,
   libXt,
   libXmu,
   libGLU,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libXext
     libXi
     libice
-    libSM
+    libsm
     libXt
     libXmu
     libGLU
diff --git a/pkgs/by-name/sl/slop/package.nix b/pkgs/by-name/sl/slop/package.nix
index da7536f4f2e0..1d4987633000 100644
--- a/pkgs/by-name/sl/slop/package.nix
+++ b/pkgs/by-name/sl/slop/package.nix
@@ -12,7 +12,7 @@
   libXext,
   libXrender,
   icu74,
-  libSM,
+  libsm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXrender
     icu74
-    libSM
+    libsm
   ];
 
   meta = {
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 5ff4d24e3c0f..714bc729e3c7 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -10,7 +10,7 @@
   makeDesktopItem,
   libX11,
   libice,
-  libSM,
+  libsm,
   libXi,
   libXcursor,
   libXext,
@@ -89,7 +89,7 @@ buildDotnetModule rec {
     glib
     libX11
     libice
-    libSM
+    libsm
     libXi
     libXcursor
     libXext
diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index f4c44fb2151c..4cc19a53bc5d 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -8,7 +8,7 @@
   freetype,
   glib,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXext,
   libXrender,
@@ -23,7 +23,7 @@ let
     freetype
     glib
     libice
-    libSM
+    libsm
     libX11
     libXext
     libXrender
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index ab5b639d250f..dde178c48c22 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libsm,
   libice,
   libxshmfence,
   libxcb,
@@ -83,7 +84,7 @@ let
     stdenv.cc.cc
     systemd
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     libxcb
     xorg.libXcomposite
diff --git a/pkgs/by-name/su/superTux/package.nix b/pkgs/by-name/su/superTux/package.nix
index 5e73328624f7..23eb66854139 100644
--- a/pkgs/by-name/su/superTux/package.nix
+++ b/pkgs/by-name/su/superTux/package.nix
@@ -8,7 +8,7 @@
   curl,
   SDL2,
   SDL2_image,
-  libSM,
+  libsm,
   libXext,
   libpng,
   freetype,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     curl
     SDL2
     SDL2_image
-    libSM
+    libsm
     libXext
     libpng
     freetype
diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 1f4f94076ee6..49b4b0814621 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -20,7 +20,7 @@
   glm,
   gtest,
   howard-hinnant-date,
-  libSM,
+  libsm,
   libcpr,
   libpng,
   onetbb,
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     glm
     gtest
     howard-hinnant-date
-    libSM
+    libsm
     libcpr
     libpng
     onetbb
diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index ee6745c234a3..23fb6516d913 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -40,7 +40,7 @@
   libXinerama,
   libjpeg,
   libXt,
-  libSM,
+  libsm,
   freetype,
   fontconfig,
 
@@ -108,7 +108,7 @@ let
       libXft
       libXinerama
       libjpeg
-      libSM
+      libsm
       freetype
       fontconfig
     ])
diff --git a/pkgs/by-name/sy/synaesthesia/package.nix b/pkgs/by-name/sy/synaesthesia/package.nix
index 24cbbb65d8dd..3f926c227993 100644
--- a/pkgs/by-name/sy/synaesthesia/package.nix
+++ b/pkgs/by-name/sy/synaesthesia/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   SDL,
   pkg-config,
-  libSM,
+  libsm,
 }:
 stdenv.mkDerivation rec {
   pname = "synaesthesia";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     SDL
-    libSM
+    libsm
   ];
 
   meta = {
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 9975346dde35..b1262fc628ef 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -14,7 +14,7 @@
   gdk-pixbuf,
   libnotify,
   libice,
-  libSM,
+  libsm,
   libX11,
   libxkbfile,
   libXi,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libselinux
     libsepol
     libice
-    libSM
+    libsm
     libX11
     libXi
     libXtst
diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index 4450021f5437..a0ca126de535 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -6,6 +6,7 @@
   zlib,
   pcre,
   xorg,
+  libsm,
   libice,
   libjpeg,
   libtiff,
@@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
     pcre
     xorg.libX11
     libice
-    xorg.libSM
+    libsm
     xorg.libXpm
     libjpeg
     libtiff
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 07da9cfb386c..aa038c8f88cb 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libsm,
   libice,
   font-util,
   xsetroot,
@@ -151,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXext
       libice
       xorg.libXi
-      xorg.libSM
+      libsm
       xorg.libXft
       libxkbfile
       xorg.libXfont2
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 1e7736835877..83da8700efbb 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -9,7 +9,7 @@
   glew,
   libGL,
   libice,
-  libSM,
+  libsm,
   libXcursor,
   libXext,
   libXi,
@@ -51,7 +51,7 @@ buildDotnetModule (finalAttrs: {
     libGL
     glew
     libice
-    libSM
+    libsm
     libXcursor
     libXext
     libXi
diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index 4a260479cdc8..c722f7477198 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   xorgproto,
   libXext,
-  libSM,
+  libsm,
   libice,
   libXi,
   libXt,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libXrandr
     xorgproto
     libXext
-    libSM
+    libsm
     libice
     libXi
     libXt
diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index c4fea9cf164b..79314e48ebfe 100644
--- a/pkgs/by-name/tr/transcribe/package.nix
+++ b/pkgs/by-name/tr/transcribe/package.nix
@@ -13,7 +13,7 @@
   glib,
   gst_all_1,
   gtk3,
-  libSM,
+  libsm,
   libX11,
   libXtst,
   libpng12,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
       alsa-lib
       libX11
       libXtst
-      libSM
+      libsm
       libpng12
       gstreamer
       gst-plugins-base
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 3e525c47acc4..687cc202c6d5 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
 
         # Unity Bug Reporter specific dependencies
         libice
-        xorg.libSM
+        libsm
 
         # Fonts used by built-in and third party editor tools
         corefonts
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 916dbc4f262b..ff46bf0abb10 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -15,6 +15,7 @@
   krb5,
   bash,
   xorg,
+  libsm,
   libice,
   nix-update-script,
 }:
@@ -78,7 +79,7 @@ buildDotnetModule (finalAttrs: {
     xorg.libXrandr
     xorg.libXi
     libice
-    xorg.libSM
+    libsm
     xorg.libXcursor
     xorg.libXext
   ];
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 14dcb62dd6b9..2f7ef1a5222e 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libsm,
   libice,
   libxcb,
   xvidcore,
@@ -136,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     wavpack
     wayland
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXcomposite
     xorg.libXcursor
diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index 10dd8a245d1c..69daa4544335 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -9,6 +9,7 @@
   libjack2,
   curl,
   xorg,
+  libsm,
   libice,
   libGL,
   freetype,
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     (lib.getLib stdenv.cc.cc)
     libGL
-    xorg.libSM
+    libsm
     libice
     xorg.libX11
     freetype
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 3bcc5c3c1baa..048609718ce9 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -6,7 +6,7 @@
   zlib,
   libX11,
   libXext,
-  libSM,
+  libsm,
   libice,
   libxkbcommon,
   libxshmfence,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     libX11
     libXt
     libXext
-    libSM
+    libsm
     libice
     libxcb
     libxkbcommon
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 94af6b973cc7..673df5ec6b27 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -21,7 +21,7 @@
   gnutls,
   harfbuzz,
   libGL,
-  libSM,
+  libsm,
   libXext,
   libXinerama,
   libXpm,
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     harfbuzz
     libGL
-    libSM
+    libsm
     libarchive
     libass
     libbluray-full
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index dc4da170e4c1..e5f8e60a236b 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -10,7 +10,7 @@
   libXmu,
   libXaw,
   libXext,
-  libSM,
+  libsm,
   libice,
   libXpm,
   libXp,
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     libXmu
     libXaw
     libXext
-    libSM
+    libsm
     libice
     libXpm
     libXp
diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
index c895ec9f36c3..494acf864a6b 100644
--- a/pkgs/by-name/wa/wasabiwallet/package.nix
+++ b/pkgs/by-name/wa/wasabiwallet/package.nix
@@ -9,6 +9,7 @@
   fontconfig,
   openssl,
   xorg,
+  libsm,
   libice,
   zlib,
 }:
@@ -22,7 +23,7 @@ let
     (lib.getLib stdenv.cc.cc)
     xorg.libX11
     libice
-    xorg.libSM
+    libsm
     zlib
   ];
 in
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 159f6c239c62..236e1739a2c9 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libsm,
   libice,
   libxshmfence,
   libxcb,
@@ -78,7 +79,7 @@ let
     xorg.libX11
     xorg.libXt
     xorg.libXext
-    xorg.libSM
+    libsm
     libice
     libxcb
     libxkbcommon
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 36c136f2dd7d..82144ec67147 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   nss,
   xorg,
+  libsm,
   libice,
   desktop-file-utils,
   libpulseaudio,
@@ -197,7 +198,7 @@ stdenv.mkDerivation {
   buildInputs = [
     nss
     xorg.libX11
-    xorg.libSM
+    libsm
     libice
     xorg.libXtst
     desktop-file-utils
diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index d3c67b8bc17f..f22d0c7a9614 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -23,7 +23,7 @@
   zlib,
   minizip,
   asio,
-  libSM,
+  libsm,
   libice,
   libXext,
 }:
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     zlib
     minizip
     asio
-    libSM # XXX: these should be propagated by SDL2?
+    libsm # XXX: these should be propagated by SDL2?
     libice
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libXext;
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 513f25724c02..545b4f511f19 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -11,7 +11,7 @@
   libtool,
   pkg-config,
   libice,
-  libSM,
+  libsm,
   libXScrnSaver,
   libXtst,
   gobject-introspection,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libice
-    libSM
+    libsm
     libXScrnSaver
     libXtst
     glib
diff --git a/pkgs/by-name/wt/wtk/package.nix b/pkgs/by-name/wt/wtk/package.nix
index b00d1956a8ad..ad9b1eed34e8 100644
--- a/pkgs/by-name/wt/wtk/package.nix
+++ b/pkgs/by-name/wt/wtk/package.nix
@@ -4,6 +4,7 @@
   requireFile,
   unzip,
   xorg,
+  libsm,
   libice,
 }:
 
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
     xorg.libXt
     xorg.libX11
     libice
-    xorg.libSM
+    libsm
     stdenv.cc.cc
   ];
 
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index 5ebad4ab20f9..84b1ffe270fa 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -7,7 +7,7 @@
   gtk3,
   libGL,
   libGLU,
-  libSM,
+  libsm,
   libXinerama,
   libXtst,
   libXxf86vm,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     gtk3
-    libSM
+    libsm
     libXinerama
     libXtst
     libXxf86vm
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 895bf3468032..b853b4c4c337 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   libGL,
   libGLU,
-  libSM,
+  libsm,
   libXinerama,
   libXtst,
   libXxf86vm,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     curl
     gspell # wxTextCtrl spell checking
     gtk3
-    libSM
+    libsm
     libXinerama
     libXtst
     libXxf86vm
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 7a8236a7792f..973fd1d4a91c 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   libGL,
   libGLU,
-  libSM,
+  libsm,
   libXinerama,
   libXtst,
   libXxf86vm,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     gspell # wxTextCtrl spell checking
     gtk3
-    libSM
+    libsm
     libXinerama
     libXtst
     libXxf86vm
diff --git a/pkgs/by-name/x1/x11_ssh_askpass/package.nix b/pkgs/by-name/x1/x11_ssh_askpass/package.nix
index 69d543c909fe..2d1057132b2a 100644
--- a/pkgs/by-name/x1/x11_ssh_askpass/package.nix
+++ b/pkgs/by-name/x1/x11_ssh_askpass/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   pkg-config,
   xorg,
+  libsm,
   libice,
 }:
 
@@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
     xorg.libX11
     xorg.libXt
     libice
-    xorg.libSM
+    libsm
   ];
 
   meta = {
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 2e5537cd6d42..b464ac0b2861 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -15,7 +15,7 @@
   libXaw,
   libXpm,
   libXext,
-  libSM,
+  libsm,
   libice,
   perl,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libXaw
     libXpm
     libXext
-    libSM
+    libsm
     libice
     libv4l
   ];
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 3fb55ff4e6c6..5c64edaf8f4b 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -7,7 +7,7 @@
   xorgproto,
   libXt,
   libXaw,
-  libSM,
+  libsm,
   libice,
   libXmu,
   libXext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libXt
     libXaw
-    libSM
+    libsm
     libice
     libXmu
     libXext
diff --git a/pkgs/by-name/xc/xcircuit/package.nix b/pkgs/by-name/xc/xcircuit/package.nix
index b53f9374c64b..54232c377fdb 100644
--- a/pkgs/by-name/xc/xcircuit/package.nix
+++ b/pkgs/by-name/xc/xcircuit/package.nix
@@ -11,6 +11,7 @@
   tcl,
   tk,
   xorg,
+  libsm,
   libice,
   zlib,
 }:
@@ -47,7 +48,7 @@ stdenv.mkDerivation {
   buildInputs = [
     cairo
     ghostscript
-    xorg.libSM
+    libsm
     xorg.libXt
     libice
     xorg.libX11
diff --git a/pkgs/by-name/xl/xlogo/package.nix b/pkgs/by-name/xl/xlogo/package.nix
index 4ecc87e9b3a0..d4c2548652d9 100644
--- a/pkgs/by-name/xl/xlogo/package.nix
+++ b/pkgs/by-name/xl/xlogo/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   xorg,
+  libsm,
   autoreconfHook,
   pkg-config,
   util-macros,
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     xorg.libX11
     xorg.libXext
-    xorg.libSM
+    libsm
     xorg.libXmu
     xorg.libXaw
     xorg.libXt
diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
index 2e28be64ee9a..54d5facb3971 100644
--- a/pkgs/by-name/xp/xpilot-ng/package.nix
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libX11,
-  libSM,
+  libsm,
   libXext,
   SDL,
   libGLU,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
   buildInputs = [
     libX11
-    libSM
+    libsm
     libXext
     SDL
     SDL_ttf
diff --git a/pkgs/by-name/xs/xspim/package.nix b/pkgs/by-name/xs/xspim/package.nix
index 8de29d848664..58e65b235083 100644
--- a/pkgs/by-name/xs/xspim/package.nix
+++ b/pkgs/by-name/xs/xspim/package.nix
@@ -6,6 +6,7 @@
   bison,
   flex,
   xorg,
+  libsm,
   libice,
 }:
 
@@ -26,7 +27,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXaw
     xorg.libXext
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 2cd9f8aa35b0..c75aa34637be 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  libsm,
   libice,
   xorgproto,
   luit,
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
     xorg.libXt
     xorg.libXext
     xorg.libX11
-    xorg.libSM
+    libsm
     libice
     ncurses
     freetype
diff --git a/pkgs/by-name/ya/yabasic/package.nix b/pkgs/by-name/ya/yabasic/package.nix
index ea31e7f753c0..3213e98bc5fc 100644
--- a/pkgs/by-name/ya/yabasic/package.nix
+++ b/pkgs/by-name/ya/yabasic/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  libSM,
+  libsm,
   libX11,
   libXt,
   libffi,
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    libSM
+    libsm
     libX11
     libXt
     libffi
diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 2f6125950a2a..9e1ba0c79ac8 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -7,6 +7,7 @@
   fontconfig,
   freetype,
   xorg,
+  libsm,
   libice,
 }:
 
@@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     libice
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXext
     xorg.libXrender
diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
index 3fba8acd0e1e..8f77173f9c7a 100644
--- a/pkgs/desktops/lxqt/obconf-qt/default.nix
+++ b/pkgs/desktops/lxqt/obconf-qt/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libSM,
+  libsm,
   libXdmcp,
   libpthread-stubs,
   lxqt-build-tools,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libSM
+    libsm
     libXdmcp
     libpthread-stubs
     openbox
diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
index cba2e8c7d722..06eed5cb86e9 100644
--- a/pkgs/desktops/mate/mate-session-manager/default.nix
+++ b/pkgs/desktops/mate/mate-session-manager/default.nix
@@ -7,7 +7,7 @@
   xtrans,
   dbus-glib,
   systemd,
-  libSM,
+  libsm,
   libXtst,
   glib,
   gtk3,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dbus-glib
     systemd
-    libSM
+    libsm
     libXtst
     gtk3
     mate-desktop
diff --git a/pkgs/development/embedded/arduino/arduino-core/default.nix b/pkgs/development/embedded/arduino/arduino-core/default.nix
index 0d1b3509555f..2698735cd2fa 100644
--- a/pkgs/development/embedded/arduino/arduino-core/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-core/default.nix
@@ -20,6 +20,7 @@
   upx,
   fontconfig,
   xorg,
+  libsm,
   gcc,
   atk,
   glib,
@@ -74,7 +75,7 @@ let
     libusb-compat-0_1
     pango
     udev
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXext
     xorg.libXft
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 828925f3d326..e8c52bc735c9 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -11,7 +11,7 @@
       cups
       gcc-unwrapped
       libGL
-      xorg.libSM
+      libsm
       libice
       xorg.libX11
       xorg.libXau
diff --git a/pkgs/development/interpreters/python/manylinux/default.nix b/pkgs/development/interpreters/python/manylinux/default.nix
index 9af3f7fc7698..f90b5513091b 100644
--- a/pkgs/development/interpreters/python/manylinux/default.nix
+++ b/pkgs/development/interpreters/python/manylinux/default.nix
@@ -58,7 +58,7 @@ let
       "libXext.so.6" = xorg.libXext;
       "libXrender.so.1" = xorg.libXrender;
       "libICE.so.6" = libice;
-      "libSM.so.6" = xorg.libSM;
+      "libSM.so.6" = libsm;
       "libGL.so.1" = libGL;
       "libgobject-2.0.so.0" = glib;
       "libgthread-2.0.so.0" = glib;
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 230a33fb9cd0..bc98800be894 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -16,6 +16,7 @@
   autoconf-archive,
   x11Support ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
   xorg,
+  libsm,
   libice,
 }:
 
@@ -73,7 +74,7 @@ stdenv.mkDerivation rec {
     lib.optionals x11Support [
       xorg.libX11
       libice
-      xorg.libSM
+      libsm
     ]
     ++ lib.optional enableSystemd systemdMinimal
     ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 89aef1f27893..d05bd73fecd2 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -14,6 +14,7 @@
   libdrm,
   udev,
   xorg,
+  libsm,
   libice,
   libxcb,
   libGLU,
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXext
     xorg.libXv
     xorg.libXrandr
-    xorg.libSM
+    libsm
     libice
     nasm
     libvpx
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index a32d8dd2660e..74cc8593a638 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libsm,
   libice,
   libepoxy,
   libxkbcommon,
@@ -164,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals x11Support [
     libice
-    xorg.libSM
+    libsm
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index e7b28491bc0f..5999b1f5bac5 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -25,6 +25,7 @@
   fribidi,
   harfbuzz,
   xorg,
+  libsm,
   libice,
   libepoxy,
   libxkbcommon,
@@ -143,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     harfbuzz
     libice
-    xorg.libSM
+    libsm
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXi
diff --git a/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix b/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix
index eb2967931480..50d2b42978f7 100644
--- a/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix
@@ -34,7 +34,7 @@
   qtsvg,
   qttools,
   qtx11extras,
-  xorg,
+  libsm,
 }:
 
 mkDerivation {
@@ -61,7 +61,7 @@ mkDerivation {
     networkmanager
     qtsvg
     qtx11extras
-    xorg.libSM
+    libsm
   ];
   propagatedBuildInputs = [
     kauth
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 7614c125aa63..f60da0d51380 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -17,7 +17,7 @@
   libGL,
   libGLU,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXaw,
   libXmu,
@@ -85,7 +85,7 @@ let
         libGL
         libGLU
         libice
-        libSM
+        libsm
         libX11
         libXaw
         libXmu
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index bd9a8973c1be..188cbeaaaec8 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -51,7 +51,7 @@ deployAndroidPackage {
       xorg.libXrender
       xorg.libXtst
       libice
-      xorg.libSM
+      libsm
       libxkbfile
       libxshmfence
     ])
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index bcb2c5bce16a..9f98e73315ff 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -25,7 +25,7 @@
   gtk3,
   libGL,
   libGLU,
-  libSM,
+  libsm,
   libXinerama,
   libXtst,
   libXxf86vm,
@@ -102,7 +102,7 @@ buildPythonPackage rec {
     gst_all_1.gstreamer
     libGL
     libGLU
-    libSM
+    libsm
     libXinerama
     libXtst
     libXxf86vm
diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index a7f09a4cd35a..3d6c6d2f2df3 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -14,7 +14,7 @@
   libglvnd,
   libice,
   libkrb5,
-  libSM,
+  libsm,
   libX11,
   libxcb,
   libXi,
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     libglvnd
     libice
     libkrb5
-    libSM
+    libsm
     libX11
     libxcb
     libXi
diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
index 174470b7368c..fc0077124475 100644
--- a/pkgs/games/dwarf-fortress/unfuck.nix
+++ b/pkgs/games/dwarf-fortress/unfuck.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   libGL,
-  libSM,
+  libsm,
   SDL,
   SDL_image,
   SDL_ttf,
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
     pkg-config
   ];
   buildInputs = [
-    libSM
+    libsm
     SDL
     SDL_image
     SDL_ttf
diff --git a/pkgs/games/speed-dreams/default.nix b/pkgs/games/speed-dreams/default.nix
index f79c691d9d4a..0dee2b64ae2e 100644
--- a/pkgs/games/speed-dreams/default.nix
+++ b/pkgs/games/speed-dreams/default.nix
@@ -12,7 +12,7 @@
   libXrandr,
   xorgproto,
   libXext,
-  libSM,
+  libsm,
   libice,
   libXi,
   libXt,
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
     libXrandr
     xorgproto
     libXext
-    libSM
+    libsm
     libice
     libXi
     libXt
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index a3b48bb95acd..8acc070439ca 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -4,6 +4,7 @@
   replaceVars,
   fontconfig,
   xorg,
+  libsm,
   xrdb,
   xmessage,
   lsof,
@@ -56,7 +57,7 @@ mkKdeDerivation {
     libqalculate
     pipewire
 
-    xorg.libSM
+    libsm
     xorg.libXcursor
     xorg.libXtst
     xorg.libXft
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 05be5e807ada..6e0abf84ca1b 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -30,6 +30,7 @@
   x11Support ? true,
   freetype,
   xorg,
+  libsm,
   libice,
   waylandSupport ? true,
   pango,
@@ -138,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXext
     xorg.libXft
     xorg.libXfixes
-    xorg.libSM
+    libsm
     expat
   ]
   ++ lib.optionals waylandSupport [
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 12f8d5609bcb..cb0edc09ac19 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   perlPackages,
   xorg,
+  libsm,
   libice,
   libcap,
   alsa-lib,
@@ -142,7 +143,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional jackaudioSupport libjack2
     ++ lib.optionals x11Support [
       libice
-      xorg.libSM
+      libsm
       xorg.libX11
       xorg.libXi
       xorg.libXtst
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 97264a6c1d88..7abd37f4a7b8 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libsm,
   xtrans,
   xorgproto,
   xauth,
@@ -82,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     pam
     perl
     libfontenc # for -DTVNC_SYSTEMX11=1
-    xorg.libSM
+    libsm
     xorg.libX11
     xorg.libXdamage # for -DTVNC_SYSTEMX11=1
     xorg.libXdmcp # for -DTVNC_SYSTEMX11=1
