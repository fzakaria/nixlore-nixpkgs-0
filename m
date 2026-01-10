From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] treewide: rename all references to xorg.libICE to libice
Date: Sat, 10 Jan 2026 21:52:16 +0000
Message-ID: <478832.patch.d85031b32956@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/d85031b32956f2bdc54c5e4dc92f34279ee83c43
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix         | 3 ++-
 pkgs/applications/editors/jetbrains/ides/rider.nix          | 4 ++--
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 .../applications/graphics/unigine-superposition/default.nix | 6 +++---
 pkgs/applications/misc/avalonia-ilspy/default.nix           | 4 ++--
 pkgs/applications/misc/input-leap/default.nix               | 4 ++--
 pkgs/applications/networking/dropbox/default.nix            | 2 +-
 .../networking/instant-messengers/pidgin/default.nix        | 4 ++--
 pkgs/applications/science/math/wolfram-engine/default.nix   | 3 ++-
 pkgs/applications/window-managers/ion-3/default.nix         | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix         | 4 ++--
 pkgs/by-name/af/afterstep/package.nix                       | 4 ++--
 pkgs/by-name/aj/aja-desktop-software/package.nix            | 2 +-
 pkgs/by-name/al/alttpr-opentracker/package.nix              | 3 ++-
 pkgs/by-name/an/anydesk/package.nix                         | 3 ++-
 pkgs/by-name/as/astromenace/package.nix                     | 3 ++-
 pkgs/by-name/at/ataripp/package.nix                         | 4 ++--
 pkgs/by-name/av/avalonia/package.nix                        | 4 ++--
 pkgs/by-name/bu/budgie-session/package.nix                  | 4 ++--
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix              | 3 ++-
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix              | 3 ++-
 pkgs/by-name/co/conda/package.nix                           | 3 ++-
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/ds/dssi/package.nix                            | 4 ++--
 pkgs/by-name/en/enpass/package.nix                          | 3 ++-
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                        | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/freeglut/package.nix                        | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/ga/galaxy-buds-client/package.nix              | 3 ++-
 pkgs/by-name/ge/gencfsm/package.nix                         | 3 ++-
 pkgs/by-name/gh/ghostscript/package.nix                     | 3 ++-
 pkgs/by-name/gk/gkrellm/package.nix                         | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                            | 3 ++-
 pkgs/by-name/gn/gnome-session/package.nix                   | 4 ++--
 pkgs/by-name/gr/gravit/package.nix                          | 4 ++--
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/id/ida-free/package.nix                        | 3 ++-
 pkgs/by-name/ki/kingstvis/package.nix                       | 3 ++-
 pkgs/by-name/la/lattice-diamond/package.nix                 | 3 ++-
 pkgs/by-name/li/libmatchbox/package.nix                     | 4 ++--
 pkgs/by-name/li/libxfce4ui/package.nix                      | 4 ++--
 pkgs/by-name/li/libxklavier/package.nix                     | 3 ++-
 pkgs/by-name/li/lincity/package.nix                         | 4 ++--
 pkgs/by-name/li/lirc/package.nix                            | 4 ++--
 pkgs/by-name/lm/lms/package.nix                             | 4 ++--
 pkgs/by-name/lu/lunacy/package.nix                          | 6 +++---
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/lw/lwm/package.nix                             | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/mc/mc/package.nix                              | 4 ++--
 pkgs/by-name/me/megaglest/package.nix                       | 3 ++-
 pkgs/by-name/mu/muse-sounds-manager/package.nix             | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/nc/ncview/package.nix                          | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                        | 3 ++-
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/op/openscad-unstable/package.nix               | 4 ++--
 pkgs/by-name/pi/pixieditor/package.nix                      | 4 ++--
 pkgs/by-name/pl/plasticscm-client-gui/package.nix           | 2 +-
 pkgs/by-name/po/povray/package.nix                          | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix              | 2 +-
 pkgs/by-name/ri/rigsofrods-bin/package.nix                  | 4 ++--
 pkgs/by-name/ro/robo3t/package.nix                          | 3 ++-
 pkgs/by-name/rt/rtabmap/package.nix                         | 3 ++-
 pkgs/by-name/ry/ryubing/package.nix                         | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/se/segger-jlink/qt4-bundled.nix                | 3 ++-
 pkgs/by-name/se/segger-ozone/package.nix                    | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix       | 4 ++--
 pkgs/by-name/sp/spideroak/package.nix                       | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                           | 3 ++-
 pkgs/by-name/su/survex/package.nix                          | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/te/ted/package.nix                             | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                        | 3 ++-
 pkgs/by-name/tk/tkmm/package.nix                            | 4 ++--
 pkgs/by-name/to/torcs/package.nix                           | 4 ++--
 pkgs/by-name/un/unityhub/package.nix                        | 2 +-
 pkgs/by-name/v2/v2rayn/package.nix                          | 3 ++-
 pkgs/by-name/vi/viber/package.nix                           | 3 ++-
 pkgs/by-name/vi/vital/package.nix                           | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wa/wasabiwallet/package.nix                    | 3 ++-
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/we/wemeet/package.nix                          | 3 ++-
 pkgs/by-name/wi/widelands/package.nix                       | 4 ++--
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/wt/wtk/package.nix                             | 3 ++-
 pkgs/by-name/x1/x11_ssh_askpass/package.nix                 | 3 ++-
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xc/xcircuit/package.nix                        | 3 ++-
 pkgs/by-name/xs/xspim/package.nix                           | 3 ++-
 pkgs/by-name/xt/xterm/package.nix                           | 3 ++-
 pkgs/by-name/zo/zoom/package.nix                            | 3 ++-
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/interpreters/python/conda/default.nix      | 2 +-
 pkgs/development/interpreters/python/manylinux/default.nix  | 2 +-
 pkgs/development/libraries/dbus/default.nix                 | 3 ++-
 pkgs/development/libraries/gstreamer/vaapi/default.nix      | 3 ++-
 pkgs/development/libraries/gtk/3.x.nix                      | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix                      | 3 ++-
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix             | 2 +-
 pkgs/development/tools/rgp/default.nix                      | 4 ++--
 pkgs/games/speed-dreams/default.nix                         | 4 ++--
 pkgs/os-specific/linux/conky/default.nix                    | 3 ++-
 pkgs/servers/pulseaudio/default.nix                         | 3 ++-
 117 files changed, 225 insertions(+), 179 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 8c837cfdd851..cd944d6a516c 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -71,6 +71,7 @@
   wayland,
   xkeyboard_config,
   xorg,
+  libice,
   zlib,
   makeDesktopItem,
   tiling_wm, # if we are using a tiling wm, need to set _JAVA_AWT_WM_NONREPARENTING in wrapper
@@ -175,7 +176,7 @@ let
             xcbutilkeysyms
             xcbutilimage
             xcbutilcursor
-            xorg.libICE
+            libice
             xorg.libSM
             libxkbfile
             libXcomposite
diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 5fde0c16fbff..5b97a144745f 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -10,7 +10,7 @@
   libxcrypt,
   lttng-ust_2_12,
   musl,
-  libICE,
+  libice,
   libSM,
   libX11,
   dotnetCorePackages,
@@ -73,7 +73,7 @@ in
   ];
   extraLdPath = lib.optionals (stdenv.hostPlatform.isLinux) [
     # Avalonia dependencies needed for dotMemory
-    libICE
+    libice
     libSM
     libX11
   ];
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 752be0d2484c..ba3395814114 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -25,7 +25,7 @@
   libXau,
   libXmu,
   libsodium,
-  libICE,
+  libice,
   wayland-scanner,
   vimPlugins,
   makeWrapper,
@@ -178,7 +178,7 @@ stdenv.mkDerivation {
   # All X related dependencies
   ++ lib.optionals (guiSupport == "gtk2" || guiSupport == "gtk3") [
     libSM
-    libICE
+    libice
     libX11
     libXext
     libXpm
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index c1bd6e8c12f7..1bcb016858cb 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -16,7 +16,7 @@
   libXrandr,
   mailspring,
   libX11,
-  libICE,
+  libice,
   libXrender,
   autoPatchelfHook,
   makeWrapper,
@@ -62,7 +62,7 @@ let
       libXrandr
       mailspring
       libX11
-      libICE
+      libice
       libXrender
     ];
 
@@ -119,7 +119,7 @@ buildFHSEnv {
     libXrandr
     mailspring
     libX11
-    libICE
+    libice
     libXrender
     openal
   ];
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index d9984f028989..7dfe5b49d1c8 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -5,7 +5,7 @@
   buildDotnetModule,
   dotnetCorePackages,
   libX11,
-  libICE,
+  libice,
   libSM,
   libXi,
   libXcursor,
@@ -60,7 +60,7 @@ buildDotnetModule rec {
   runtimeDeps = [
     # Avalonia UI
     libX11
-    libICE
+    libice
     libSM
     libXi
     libXcursor
diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index 5fdc6ecadcec..aca07f58f36f 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -8,7 +8,7 @@
 
   avahi,
   curl,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXdmcp,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libXinerama
     libXrandr
     libXdmcp
-    libICE
+    libice
     libSM
   ]
   ++ lib.optionals withLibei [
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 722bc6405f2c..1e3581f82332 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -56,7 +56,7 @@ buildFHSEnv {
 
   targetPkgs =
     pkgs: with pkgs; [
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libX11
       xorg.libXcomposite
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index f3878220f640..bfda3edd76c7 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -16,7 +16,7 @@
   gtkspell2,
   intltool,
   lib,
-  libICE,
+  libice,
   libSM,
   libXScrnSaver,
   libXext,
@@ -74,7 +74,7 @@ let
         gst_all_1.gst-plugins-base
         gst_all_1.gst-plugins-good
         gst_all_1.gstreamer
-        libICE
+        libice
         libSM
         libXScrnSaver
         libXext
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 7eeb6a6e8871..f1986c17d31e 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libice,
   libxcb,
   zlib,
   libxml2,
@@ -74,7 +75,7 @@ stdenv.mkDerivation rec {
     xorg.libXcursor
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libICE
+    libice
     xorg.libSM
   ];
 
diff --git a/pkgs/applications/window-managers/ion-3/default.nix b/pkgs/applications/window-managers/ion-3/default.nix
index 195461b39beb..d8f63d6d4ae7 100644
--- a/pkgs/applications/window-managers/ion-3/default.nix
+++ b/pkgs/applications/window-managers/ion-3/default.nix
@@ -5,7 +5,7 @@
   lua,
   gettext,
   groff,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXext,
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    libICE
+    libice
     libSM
     libX11
     libXext
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 8096d2f40296..24da058db2c7 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -167,7 +167,7 @@ rec {
         xorg.libXxf86vm
         xorg.libXi
         xorg.libSM
-        xorg.libICE
+        libice
         freetype
         curlWithGnuTls
         nspr
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index b33910cc9c1f..40aab3e1aab5 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -3,7 +3,7 @@
   dotnetCorePackages,
   fontconfig,
   lib,
-  libICE,
+  libice,
   libSM,
   libX11,
   stdenv,
@@ -56,7 +56,7 @@
       lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
         setupHook = writeText "setupHook.sh" ''
           prependToVar dotnetRuntimeDeps \
-            "${lib.getLib libICE}" \
+            "${lib.getLib libice}" \
             "${lib.getLib libSM}" \
             "${lib.getLib libX11}"
         '';
diff --git a/pkgs/by-name/af/afterstep/package.nix b/pkgs/by-name/af/afterstep/package.nix
index f7b4e1634e4e..e55a522f9e4b 100644
--- a/pkgs/by-name/af/afterstep/package.nix
+++ b/pkgs/by-name/af/afterstep/package.nix
@@ -6,7 +6,7 @@
   dbus,
   fltk13,
   gtk2,
-  libICE,
+  libice,
   libSM,
   libtiff,
   pkg-config,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     fltk13
     gtk2
-    libICE
+    libice
     libSM
     libtiff
   ];
diff --git a/pkgs/by-name/aj/aja-desktop-software/package.nix b/pkgs/by-name/aj/aja-desktop-software/package.nix
index ed2874efd7fa..5bdb5d2c7272 100644
--- a/pkgs/by-name/aj/aja-desktop-software/package.nix
+++ b/pkgs/by-name/aj/aja-desktop-software/package.nix
@@ -86,7 +86,7 @@ buildFHSEnv {
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
       xorg.libSM
-      xorg.libICE
+      libice
       libxkbcommon
       dbus
       avahi
diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
index 398563c48fd7..9e8bf8bb9a01 100644
--- a/pkgs/by-name/al/alttpr-opentracker/package.nix
+++ b/pkgs/by-name/al/alttpr-opentracker/package.nix
@@ -14,6 +14,7 @@
   openssl,
   xinput,
   xorg,
+  libice,
 }:
 buildDotnetModule rec {
   pname = "opentracker";
@@ -52,7 +53,7 @@ buildDotnetModule rec {
     gtk3
     openssl
     xinput
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXi
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 1276eb0df1e5..631d982c6ff6 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libice,
   libxkbfile,
   libxcb,
   minizip,
@@ -76,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     xorg.libXtst
     xorg.libXt
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libXrender
   ];
diff --git a/pkgs/by-name/as/astromenace/package.nix b/pkgs/by-name/as/astromenace/package.nix
index 87a490d46371..139a1a2502d7 100644
--- a/pkgs/by-name/as/astromenace/package.nix
+++ b/pkgs/by-name/as/astromenace/package.nix
@@ -7,6 +7,7 @@
   ninja,
   makeWrapper,
   xorg,
+  libice,
   libGLU,
   libGL,
   SDL2,
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    xorg.libICE
+    libice
     xorg.libX11
     xorg.libXinerama
     libGLU
diff --git a/pkgs/by-name/at/ataripp/package.nix b/pkgs/by-name/at/ataripp/package.nix
index 427aac0c0c21..c53506f92eb8 100644
--- a/pkgs/by-name/at/ataripp/package.nix
+++ b/pkgs/by-name/at/ataripp/package.nix
@@ -5,7 +5,7 @@
   alsa-lib,
   fetchurl,
   gcc-unwrapped,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXext,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL
     alsa-lib
     gcc-unwrapped
-    libICE
+    libice
     libSM
     libX11
     libXext
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 538b29b58c21..c9398f95e27c 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -5,7 +5,7 @@
   fetchzip,
   fontconfig,
   lib,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXcursor,
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation (
         patchShebangs build.sh
 
         substituteInPlace src/Avalonia.X11/ICELib.cs \
-          --replace-fail '"libICE.so.6"' '"${lib.getLib libICE}/lib/libICE.so.6"'
+          --replace-fail '"libICE.so.6"' '"${lib.getLib libice}/lib/libICE.so.6"'
         substituteInPlace src/Avalonia.X11/SMLib.cs \
           --replace-fail '"libSM.so.6"' '"${lib.getLib libSM}/lib/libSM.so.6"'
         substituteInPlace src/Avalonia.X11/XLib.cs \
diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
index 307d6febde4a..78fc2516b54e 100644
--- a/pkgs/by-name/bu/budgie-session/package.nix
+++ b/pkgs/by-name/bu/budgie-session/package.nix
@@ -14,7 +14,7 @@
   gnome-settings-daemon,
   dbus,
   json-glib,
-  libICE,
+  libice,
   xmlto,
   docbook_xsl,
   docbook_xml_dtd_412,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk3
-    libICE
+    libice
     gnome-desktop
     json-glib
     xtrans
diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 77dfa24fc3cf..9fb25b74cccd 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -20,6 +20,7 @@
   nspr,
   nss,
   xorg,
+  libice,
   buildFHSEnv,
   copyDesktopItems,
   makeDesktopItem,
@@ -65,7 +66,7 @@ let
       libxslt
       nspr
       nss
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libX11
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 0ff41d49737b..f2d9a0ce7e8b 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libice,
   libxcb,
   buildFHSEnv,
   copyDesktopItems,
@@ -78,7 +79,7 @@ let
       nspr
       nss
       wayland
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libX11
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 50c657d7f893..649a88c2f8fa 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libGL,
   xorg,
+  libice,
   zlib,
   # Conda installs its packages and environments under this directory
   installationPath ? "~/.conda",
@@ -16,7 +17,7 @@
   condaDeps ? [
     stdenv.cc
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libX11
     xorg.libXau
     xorg.libXi
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index d6d6f4ceeb5a..b30e58b71ff6 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libice,
   libxcb,
   buildFHSEnv,
   bash,
@@ -222,7 +223,7 @@ buildFHSEnv {
       python3.pkgs.numpy
       udev
       xdg-utils # xdg-open needed to open URLs
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libX11
       xorg.libXcomposite
diff --git a/pkgs/by-name/ds/dssi/package.nix b/pkgs/by-name/ds/dssi/package.nix
index 43eb9c06ce32..4bac543c8eec 100644
--- a/pkgs/by-name/ds/dssi/package.nix
+++ b/pkgs/by-name/ds/dssi/package.nix
@@ -14,7 +14,7 @@
   autoconf,
   automake,
   xorgproto,
-  libICE,
+  libice,
   pkg-config,
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libsamplerate
     libtool
     xorgproto
-    libICE
+    libice
   ];
 
   meta = {
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index da14a62ea40a..5fafee0be990 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   dpkg,
   xorg,
+  libice,
   libxcb,
   glib,
   libGLU,
@@ -54,7 +55,7 @@ let
     xorg.libX11
     xorg.libXi
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libXrender
     xorg.libXScrnSaver
     libxcb
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index b2c6b1799f65..d5e759ca5cd8 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -15,7 +15,7 @@
   libXext,
   libXt,
   libSM,
-  libICE,
+  libice,
   libpng,
   pkg-config,
   gettext,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXt
     libSM
-    libICE
+    libice
     libpng
     gettext
   ];
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index b0d5072db3a8..0002806348de 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -4,7 +4,7 @@
   factorio-utils,
   fetchurl,
   libGL,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXcursor,
@@ -243,7 +243,7 @@ let
       libPath = lib.makeLibraryPath [
         alsa-lib
         libGL
-        libICE
+        libice
         libSM
         libX11
         libXcursor
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index d2d05b651f0d..ef57ce12185b 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -7,7 +7,7 @@
   freealut,
   libGLU,
   libGL,
-  libICE,
+  libice,
   libjpeg,
   openal,
   plib,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     freealut
     libGLU
     libGL
-    libICE
+    libice
     libjpeg
     openal
     openscenegraph
diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index c6d5d0883f5d..028bb23b892a 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  libICE,
+  libice,
   libXext,
   libXi,
   libXrandr,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    libICE
+    libice
     libXext
     libXi
     libXrandr
diff --git a/pkgs/by-name/fr/fricas/package.nix b/pkgs/by-name/fr/fricas/package.nix
index 95bb1e5ee3a6..7e4c5f219f4a 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -5,7 +5,7 @@
   sbcl,
   libX11,
   libXpm,
-  libICE,
+  libice,
   libSM,
   libXt,
   libXau,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     sbcl
     libX11
     libXpm
-    libICE
+    libice
     libSM
     libXt
     libXau
diff --git a/pkgs/by-name/ga/galaxy-buds-client/package.nix b/pkgs/by-name/ga/galaxy-buds-client/package.nix
index eb16155be2aa..b3d50bfe298a 100644
--- a/pkgs/by-name/ga/galaxy-buds-client/package.nix
+++ b/pkgs/by-name/ga/galaxy-buds-client/package.nix
@@ -8,6 +8,7 @@
   glib,
   libglvnd,
   xorg,
+  libice,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
@@ -46,7 +47,7 @@ buildDotnetModule rec {
   runtimeDeps = [
     libglvnd
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libX11
   ];
 
diff --git a/pkgs/by-name/ge/gencfsm/package.nix b/pkgs/by-name/ge/gencfsm/package.nix
index 780684a117ff..d5673d048953 100644
--- a/pkgs/by-name/ge/gencfsm/package.nix
+++ b/pkgs/by-name/ge/gencfsm/package.nix
@@ -15,6 +15,7 @@
   vala,
   wrapGAppsHook3,
   xorg,
+  libice,
   gobject-introspection,
 }:
 
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     gtk3
     libgee
     xorg.libSM
-    xorg.libICE
+    libice
     libsecret
   ];
 
diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index 72b8d217748e..7210c8c34e08 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -27,6 +27,7 @@
   cupsSupport ? config.ghostscript.cups or (!stdenv.hostPlatform.isDarwin),
   cups,
   x11Support ? cupsSupport,
+  libice,
   xorg, # with CUPS, X11 only adds very little
   dynamicDrivers ? true,
 
@@ -130,7 +131,7 @@ stdenv.mkDerivation rec {
     openjpeg
   ]
   ++ lib.optionals x11Support [
-    xorg.libICE
+    libice
     xorg.libX11
     xorg.libXext
     xorg.libXt
diff --git a/pkgs/by-name/gk/gkrellm/package.nix b/pkgs/by-name/gk/gkrellm/package.nix
index 9db44ac580f3..90d6d3f80241 100644
--- a/pkgs/by-name/gk/gkrellm/package.nix
+++ b/pkgs/by-name/gk/gkrellm/package.nix
@@ -8,7 +8,7 @@
   gtk2,
   libX11,
   libSM,
-  libICE,
+  libice,
   which,
   copyDesktopItems,
   makeDesktopItem,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk2
     libX11
     libSM
-    libICE
+    libice
   ];
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 1b7b9655a6b7..e138069997e6 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libGLU,
   xorg,
+  libice,
   opencascade-occt,
   llvmPackages,
   python3Packages,
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXinerama
     xorg.libX11
     xorg.libSM
-    xorg.libICE
+    libice
   ]
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
index 4fc3f41a0ed4..bcb2f7e15e56 100644
--- a/pkgs/by-name/gn/gnome-session/package.nix
+++ b/pkgs/by-name/gn/gnome-session/package.nix
@@ -17,7 +17,7 @@
   gnome-shell,
   dbus,
   json-glib,
-  libICE,
+  libice,
   xmlto,
   docbook_xsl,
   docbook_xml_dtd_45,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     gtk4
-    libICE
+    libice
     gnome-desktop
     json-glib
     xtrans
diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
index 6701a6f18b63..7286cd91b2ad 100644
--- a/pkgs/by-name/gr/gravit/package.nix
+++ b/pkgs/by-name/gr/gravit/package.nix
@@ -7,7 +7,7 @@
   SDL_ttf,
   SDL_image,
   libSM,
-  libICE,
+  libice,
   libGLU,
   libGL,
   libpng,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     lua5
     libpng
     libSM
-    libICE
+    libice
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 31fb30d52286..4720254b72f1 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -42,7 +42,7 @@ buildFHSEnv {
       ocl-icd # needed for opencl
       numactl # needed by hfs ocl backend
       zstd # needed from 20.0
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libXmu
       xorg.libXi
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index a0c25284f576..458d252e6ea1 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -7,7 +7,7 @@
   libX11,
   zlib,
   libSM,
-  libICE,
+  libice,
   libXext,
   freetype,
   libXrender,
@@ -37,7 +37,7 @@ let
     libX11
     zlib
     libSM
-    libICE
+    libice
     libXext
     freetype
     libXrender
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index 636cebd144fb..eeda9782f253 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -6,7 +6,7 @@
   libXmu,
   libXi,
   libX11,
-  libICE,
+  libice,
   libGLU,
   libGL,
   libSM,
@@ -25,7 +25,7 @@ let
     libXi
     libX11
     libglut
-    libICE
+    libice
     libGLU
     libGL
     libSM
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 300ed43280db..bf7ea596044f 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -14,7 +14,7 @@
   giflib,
   glib,
   imlib2,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXcomposite,
@@ -71,7 +71,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     giflib
     glib
     imlib2
-    libICE
+    libice
     libSM
     libX11
     libXcomposite
diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index 4128dfdc6a1e..fdd9cfdbab76 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -18,6 +18,7 @@
   openssl,
   stdenv,
   xorg,
+  libice,
   libxcb,
   zlib,
 }:
@@ -55,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     libxkbcommon
     openssl
     stdenv.cc.cc
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXau
diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 812b4545515b..51f1283afa5d 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -9,6 +9,7 @@
   libGL,
   xkeyboard_config,
   xorg,
+  libice,
   libxcb,
   zlib,
 }:
@@ -32,7 +33,7 @@ buildFHSEnv {
     glib
     libGL
     xkeyboard_config
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXext
diff --git a/pkgs/by-name/la/lattice-diamond/package.nix b/pkgs/by-name/la/lattice-diamond/package.nix
index 462101b67a30..cd952174e386 100644
--- a/pkgs/by-name/la/lattice-diamond/package.nix
+++ b/pkgs/by-name/la/lattice-diamond/package.nix
@@ -11,6 +11,7 @@
   freetype,
   fontconfig,
   xorg,
+  libice,
   libusb-compat-0_1,
   coreutils,
 }:
@@ -124,7 +125,7 @@ stdenv.mkDerivation {
     freetype
     fontconfig
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libXrender
     xorg.libXext
     xorg.libX11
diff --git a/pkgs/by-name/li/libmatchbox/package.nix b/pkgs/by-name/li/libmatchbox/package.nix
index 2faa140afea7..46b9844bdfd3 100644
--- a/pkgs/by-name/li/libmatchbox/package.nix
+++ b/pkgs/by-name/li/libmatchbox/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
-  libICE,
+  libice,
   libjpeg,
   libpng,
   libX11,
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
   propagatedBuildInputs = [
-    libICE
+    libice
     libjpeg
     libpng
     libX11
diff --git a/pkgs/by-name/li/libxfce4ui/package.nix b/pkgs/by-name/li/libxfce4ui/package.nix
index c809c5cd15d6..d2d56098adee 100644
--- a/pkgs/by-name/li/libxfce4ui/package.nix
+++ b/pkgs/by-name/li/libxfce4ui/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   xfce4-dev-tools,
   wrapGAppsHook3,
-  libICE,
+  libice,
   libSM,
   libepoxy,
   libgtop,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libICE
+    libice
     libSM
     libepoxy
     libgtop
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index ff368e299a6b..008c49343b68 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -9,6 +9,7 @@
   xkeyboard_config,
   libxml2,
   xorg,
+  libice,
   xkbcomp,
   libxkbfile,
   docbook_xsl,
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     xorg.libXi
     xkeyboard_config
     libxml2
-    xorg.libICE
+    libice
     glib
     libxkbfile
     isocodes
diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index 7f32ad174340..0f08808016a5 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -7,7 +7,7 @@
   libX11,
   libXext,
   xorgproto,
-  libICE,
+  libice,
   libSM,
   libpng12,
   zlib,
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];
 
   buildInputs = [
-    libICE
+    libice
     libpng12
     libSM
     libX11
diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index 21ccc1a8dd31..58f9a092e701 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -14,7 +14,7 @@
   systemd,
   libusb-compat-0_1,
   libftdi1,
-  libICE,
+  libice,
   libSM,
   libX11,
 }:
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     systemd
     libusb-compat-0_1
     libftdi1
-    libICE
+    libice
     libSM
     libX11
   ];
diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 3137d88a0563..ba3a11d6733a 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -14,7 +14,7 @@
   ffmpeg,
   zlib,
   libSM,
-  libICE,
+  libice,
   stb,
   openssl,
   xxHash,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     ffmpeg
     zlib
     libSM
-    libICE
+    libice
     stb
     openssl
     xxHash
diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
index e5770012c882..00f9bbc913d0 100644
--- a/pkgs/by-name/lu/lunacy/package.nix
+++ b/pkgs/by-name/lu/lunacy/package.nix
@@ -10,7 +10,7 @@
   libX11,
   lttng-ust,
   icu,
-  libICE,
+  libice,
   libSM,
   libXcursor,
   openssl,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig.lib
 
     # Runtime deps
-    libICE
+    libice
     libSM
     libX11
     libXcursor
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # will add to the RPATH of executable only
   runtimeDependencies = [
-    libICE
+    libice
     libSM
     libX11
     libXcursor
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index d0fecac9936a..4347edaa0fdd 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -45,7 +45,7 @@ let
       xorg.libXfixes
       xorg.libXtst
       xorg.libXScrnSaver
-      xorg.libICE
+      libice
       xorg.libXt
     ];
   gstreamerDeps =
diff --git a/pkgs/by-name/lw/lwm/package.nix b/pkgs/by-name/lw/lwm/package.nix
index 0d2aed4af706..35419f104a72 100644
--- a/pkgs/by-name/lw/lwm/package.nix
+++ b/pkgs/by-name/lw/lwm/package.nix
@@ -6,7 +6,7 @@
   libX11,
   libSM,
   libXext,
-  libICE,
+  libice,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     libX11
     libSM
     libXext
-    libICE
+    libice
   ];
 
   dontConfigure = true;
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index ae11a8693680..6a280559af06 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libice,
   libxcb,
   zlib,
   # options
@@ -116,7 +117,7 @@ stdenv.mkDerivation {
     xcbutilimage
     xcbutilkeysyms
     xkeyboard_config
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
index 3d67cad87cc6..e5ce24cce6df 100644
--- a/pkgs/by-name/mc/mc/package.nix
+++ b/pkgs/by-name/mc/mc/package.nix
@@ -8,7 +8,7 @@
   gpm,
   file,
   e2fsprogs,
-  libICE,
+  libice,
   perl,
   zip,
   unzip,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     file
     gettext
     glib
-    libICE
+    libice
     libssh2
     openssl
     slang
diff --git a/pkgs/by-name/me/megaglest/package.nix b/pkgs/by-name/me/megaglest/package.nix
index 91b2b7c1a877..53ad3ba03d65 100644
--- a/pkgs/by-name/me/megaglest/package.nix
+++ b/pkgs/by-name/me/megaglest/package.nix
@@ -22,6 +22,7 @@
   fontconfig,
   freetype,
   xorg,
+  libice,
   makeWrapper,
   bash,
   which,
@@ -38,7 +39,7 @@ let
     paths = [
       SDL2
       xorg.libSM
-      xorg.libICE
+      libice
       xorg.libX11
       xorg.libXext
       xercesc
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index ab19be802e90..6e8c13901c03 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -10,7 +10,7 @@
   libXext,
   libXi,
   libXrandr,
-  libICE,
+  libice,
   libSM,
   openssl,
   unzip,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libXext
     libXi
     libXrandr
-    libICE
+    libice
     libSM
     openssl
   ];
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index c2045eeb3060..87fecd91e4d9 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -15,7 +15,7 @@
   ninja,
   xvfb-run,
   libxcvt,
-  libICE,
+  libice,
   libX11,
   libXcomposite,
   libXcursor,
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
     # X11 client
     gtk4
-    libICE
+    libice
     libX11
     libXcomposite
     libXcursor
diff --git a/pkgs/by-name/nc/ncview/package.nix b/pkgs/by-name/nc/ncview/package.nix
index 9845006113ae..84f7703a7342 100644
--- a/pkgs/by-name/nc/ncview/package.nix
+++ b/pkgs/by-name/nc/ncview/package.nix
@@ -7,6 +7,7 @@
   udunits,
   netcdf,
   xorg,
+  libice,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     netcdf
     udunits
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXaw
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index ae3ad8c13851..f806522f5abf 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libice,
   libxshmfence,
   libxcb,
   alsa-lib,
@@ -72,7 +73,7 @@ let
     pango
     stdenv.cc.cc
     systemd
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     libxcb
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 306cdd851948..33ff1e60087b 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -11,7 +11,7 @@
   libXcursor,
   libXau,
   libXrandr,
-  libICE,
+  libice,
   libSM,
   imlib2,
   pango,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libXcursor
     libXau
     libXrandr
-    libICE
+    libice
     libSM
     libstartup_notification
     python3
diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index b4e57ca17e3f..2aa68b7e6f07 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -25,7 +25,7 @@
   hidapi,
   lib3mf,
   libGLU,
-  libICE,
+  libice,
   libSM,
   libsForQt5,
   libspnav,
@@ -107,7 +107,7 @@ clangStdenv.mkDerivation rec {
     ]
     ++ lib.optionals clangStdenv.hostPlatform.isLinux [
       xorg.libXdmcp
-      libICE
+      libice
       libSM
       wayland
       wayland-protocols
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index cb836ae71fee..162f1d45bdf5 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -14,7 +14,7 @@
   openssl,
   libGL,
   libX11,
-  libICE,
+  libice,
   libSM,
   libXi,
   libXcursor,
@@ -103,7 +103,7 @@ buildDotnetModule (finalAttrs: {
     openssl
     libGL
     libX11
-    libICE
+    libice
     libSM
     libXi
     libXcursor
diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
index 59008bb453c5..f45e900dd507 100644
--- a/pkgs/by-name/pl/plasticscm-client-gui/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
@@ -50,7 +50,7 @@ buildFHSEnv {
 
       # Undocumented dependencies discovered from testing
       gtk3
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libX11
       xorg.libXcursor
diff --git a/pkgs/by-name/po/povray/package.nix b/pkgs/by-name/po/povray/package.nix
index 9dd19ef88e2a..81db08e5dfaf 100644
--- a/pkgs/by-name/po/povray/package.nix
+++ b/pkgs/by-name/po/povray/package.nix
@@ -7,7 +7,7 @@
   boost,
   zlib,
   libX11,
-  libICE,
+  libice,
   libSM,
   libpng,
   libjpeg,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     libX11
-    libICE
+    libice
     libSM
     libpng
     libjpeg
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index e001ea6ce5b7..09e90617dfab 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -50,7 +50,7 @@ buildFHSEnv rec {
       ))
       # quartus requirements
       glib
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libXau
       xorg.libXdmcp
diff --git a/pkgs/by-name/ri/rigsofrods-bin/package.nix b/pkgs/by-name/ri/rigsofrods-bin/package.nix
index 31a0701f7f82..ad478d3adc8e 100644
--- a/pkgs/by-name/ri/rigsofrods-bin/package.nix
+++ b/pkgs/by-name/ri/rigsofrods-bin/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   unzip,
   libGL,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXrandr,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libGL
-    libICE
+    libice
     libSM
     libX11
     libXrandr
diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index 211efd3046d1..8d1c1392ba17 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -6,6 +6,7 @@
   zlib,
   glib,
   xorg,
+  libice,
   libxcb,
   dbus,
   fontconfig,
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     xorg.libXrender
     xorg.libX11
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libXext
     dbus
     fontconfig
diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index 51561509629c..271a3f687588 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -15,6 +15,7 @@
   pcl,
   liblapack,
   xorg,
+  libice,
   libusb1,
   yaml-cpp,
   libnabo,
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcl'
     liblapack
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libXt
 
     ## Optional
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 25f193b56a88..b3be306bb59b 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -17,7 +17,7 @@
   vulkan-loader,
   glew,
   libGL,
-  libICE,
+  libice,
   libSM,
   libXcursor,
   libXext,
@@ -70,7 +70,7 @@ buildDotnetModule rec {
 
     # Avalonia UI
     glew
-    libICE
+    libice
     libSM
     libXcursor
     libXext
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 4a6c6a36aac9..af64ab3e6b38 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -13,7 +13,7 @@
   unzip,
   glib,
   libSM,
-  libICE,
+  libice,
   gtk2,
   libXext,
   libXft,
@@ -41,7 +41,7 @@ let
   libPath = lib.makeLibraryPath [
     glib
     libSM
-    libICE
+    libice
     gtk2
     libXext
     libXft
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index aa1e8290dc70..aea2e4df068b 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -6,7 +6,7 @@
   gdk-pixbuf-xlib,
   gettext,
   gtk2-x11,
-  libICE,
+  libice,
   libSM,
   libxcrypt,
   libXinerama,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gdk-pixbuf-xlib
     gtk2-x11
-    libICE
+    libice
     libSM
     libxcrypt
     libXinerama
diff --git a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
index 1afaf09c4358..0c24c7e340c2 100644
--- a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
+++ b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   fontconfig,
   xorg,
+  libice,
 }:
 
 stdenv.mkDerivation {
@@ -23,7 +24,7 @@ stdenv.mkDerivation {
     xorg.libXfixes
     xorg.libXcursor
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libX11
   ];
 
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index fe78af186c6d..877ca6f287b1 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -6,7 +6,7 @@
   copyDesktopItems,
   fontconfig,
   freetype,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXcursor,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     freetype
-    libICE
+    libice
     libSM
     libX11
     libXcursor
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 46bf323252e3..3538969a1588 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -8,7 +8,7 @@
   libX11,
   libXext,
   libXi,
-  libICE,
+  libice,
   libSM,
   libXt,
   libXmu,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libX11
     libXext
     libXi
-    libICE
+    libice
     libSM
     libXt
     libXmu
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 443fb3d51ab5..5ff4d24e3c0f 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -9,7 +9,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libX11,
-  libICE,
+  libice,
   libSM,
   libXi,
   libXcursor,
@@ -88,7 +88,7 @@ buildDotnetModule rec {
     freetype
     glib
     libX11
-    libICE
+    libice
     libSM
     libXi
     libXcursor
diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 38fd69606ebc..f4c44fb2151c 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -7,7 +7,7 @@
   fontconfig,
   freetype,
   glib,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXext,
@@ -22,7 +22,7 @@ let
     fontconfig
     freetype
     glib
-    libICE
+    libice
     libSM
     libX11
     libXext
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 9d9f03179387..ab5b639d250f 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libice,
   libxshmfence,
   libxcb,
   alsa-lib,
@@ -81,7 +82,7 @@ let
     pango
     stdenv.cc.cc
     systemd
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     libxcb
diff --git a/pkgs/by-name/su/survex/package.nix b/pkgs/by-name/su/survex/package.nix
index f4e1fd3f3765..ad85eadba84c 100644
--- a/pkgs/by-name/su/survex/package.nix
+++ b/pkgs/by-name/su/survex/package.nix
@@ -5,7 +5,7 @@
   ffmpeg,
   glib,
   libGLU,
-  libICE,
+  libice,
   libX11,
   libgbm,
   perl,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     # (#233265); is it required for anything?
     libGLU
     libgbm
-    libICE
+    libice
     libX11
   ];
 
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index ca46b4721acc..9975346dde35 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -13,7 +13,7 @@
   pkg-config,
   gdk-pixbuf,
   libnotify,
-  libICE,
+  libice,
   libSM,
   libX11,
   libxkbfile,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     util-linux
     libselinux
     libsepol
-    libICE
+    libice
     libSM
     libX11
     libXi
diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index eaa5c5a373d8..4450021f5437 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -6,6 +6,7 @@
   zlib,
   pcre,
   xorg,
+  libice,
   libjpeg,
   libtiff,
   libpng,
@@ -88,7 +89,7 @@ stdenv.mkDerivation rec {
     zlib
     pcre
     xorg.libX11
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libXpm
     libjpeg
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index c49cd8c70352..07da9cfb386c 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libice,
   font-util,
   xsetroot,
   xorgproto,
@@ -148,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXext
       xorg.libX11
       xorg.libXext
-      xorg.libICE
+      libice
       xorg.libXi
       xorg.libSM
       xorg.libXft
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 081b4a09d8c5..1e7736835877 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -8,7 +8,7 @@
   libX11,
   glew,
   libGL,
-  libICE,
+  libice,
   libSM,
   libXcursor,
   libXext,
@@ -50,7 +50,7 @@ buildDotnetModule (finalAttrs: {
     libX11
     libGL
     glew
-    libICE
+    libice
     libSM
     libXcursor
     libXext
diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index 4a5b46a7e722..4a260479cdc8 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -13,7 +13,7 @@
   xorgproto,
   libXext,
   libSM,
-  libICE,
+  libice,
   libXi,
   libXt,
   libXrender,
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libXext
     libSM
-    libICE
+    libice
     libXi
     libXt
     libXrender
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index e418def41ba8..3e525c47acc4 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
         vulkan-loader
 
         # Unity Bug Reporter specific dependencies
-        xorg.libICE
+        libice
         xorg.libSM
 
         # Fonts used by built-in and third party editor tools
diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 277f172ef786..916dbc4f262b 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -15,6 +15,7 @@
   krb5,
   bash,
   xorg,
+  libice,
   nix-update-script,
 }:
 
@@ -76,7 +77,7 @@ buildDotnetModule (finalAttrs: {
     xorg.libX11
     xorg.libXrandr
     xorg.libXi
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libXcursor
     xorg.libXext
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index a1a6c9c9a467..14dcb62dd6b9 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libice,
   libxcb,
   xvidcore,
   zlib,
@@ -134,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     twolame
     wavpack
     wayland
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXcomposite
diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index 1b271c81ad39..10dd8a245d1c 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -9,6 +9,7 @@
   libjack2,
   curl,
   xorg,
+  libice,
   libGL,
   freetype,
   zenity,
@@ -57,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
     libGL
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libX11
     freetype
     libjack2
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 290dbdbdb669..3bcc5c3c1baa 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -7,7 +7,7 @@
   libX11,
   libXext,
   libSM,
-  libICE,
+  libice,
   libxkbcommon,
   libxshmfence,
   libXfixes,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libXt
     libXext
     libSM
-    libICE
+    libice
     libxcb
     libxkbcommon
     libxshmfence
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index 859d202c7e2e..dc4da170e4c1 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -11,7 +11,7 @@
   libXaw,
   libXext,
   libSM,
-  libICE,
+  libice,
   libXpm,
   libXp,
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     libXaw
     libXext
     libSM
-    libICE
+    libice
     libXpm
     libXp
   ];
diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
index 9142a698c3e0..c895ec9f36c3 100644
--- a/pkgs/by-name/wa/wasabiwallet/package.nix
+++ b/pkgs/by-name/wa/wasabiwallet/package.nix
@@ -9,6 +9,7 @@
   fontconfig,
   openssl,
   xorg,
+  libice,
   zlib,
 }:
 
@@ -20,7 +21,7 @@ let
     openssl
     (lib.getLib stdenv.cc.cc)
     xorg.libX11
-    xorg.libICE
+    libice
     xorg.libSM
     zlib
   ];
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 8c054b38a787..159f6c239c62 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libice,
   libxshmfence,
   libxcb,
   pango,
@@ -78,7 +79,7 @@ let
     xorg.libXt
     xorg.libXext
     xorg.libSM
-    xorg.libICE
+    libice
     libxcb
     libxkbcommon
     libxshmfence
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 8ef0693d9fc5..36c136f2dd7d 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   nss,
   xorg,
+  libice,
   desktop-file-utils,
   libpulseaudio,
   libgcrypt,
@@ -197,7 +198,7 @@ stdenv.mkDerivation {
     nss
     xorg.libX11
     xorg.libSM
-    xorg.libICE
+    libice
     xorg.libXtst
     desktop-file-utils
     libpulseaudio
diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index 8a2ba417c0a6..d3c67b8bc17f 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -24,7 +24,7 @@
   minizip,
   asio,
   libSM,
-  libICE,
+  libice,
   libXext,
 }:
 
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     minizip
     asio
     libSM # XXX: these should be propagated by SDL2?
-    libICE
+    libice
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux libXext;
 
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index f9b5e4ff1840..513f25724c02 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -10,7 +10,7 @@
   intltool,
   libtool,
   pkg-config,
-  libICE,
+  libice,
   libSM,
   libXScrnSaver,
   libXtst,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libICE
+    libice
     libSM
     libXScrnSaver
     libXtst
diff --git a/pkgs/by-name/wt/wtk/package.nix b/pkgs/by-name/wt/wtk/package.nix
index a66ab691fd09..b00d1956a8ad 100644
--- a/pkgs/by-name/wt/wtk/package.nix
+++ b/pkgs/by-name/wt/wtk/package.nix
@@ -4,6 +4,7 @@
   requireFile,
   unzip,
   xorg,
+  libice,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
     xorg.libXpm
     xorg.libXt
     xorg.libX11
-    xorg.libICE
+    libice
     xorg.libSM
     stdenv.cc.cc
   ];
diff --git a/pkgs/by-name/x1/x11_ssh_askpass/package.nix b/pkgs/by-name/x1/x11_ssh_askpass/package.nix
index f7753cc30706..69d543c909fe 100644
--- a/pkgs/by-name/x1/x11_ssh_askpass/package.nix
+++ b/pkgs/by-name/x1/x11_ssh_askpass/package.nix
@@ -6,6 +6,7 @@
   autoreconfHook,
   pkg-config,
   xorg,
+  libice,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     xorg.libX11
     xorg.libXt
-    xorg.libICE
+    libice
     xorg.libSM
   ];
 
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 0b2e30d69757..2e5537cd6d42 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -16,7 +16,7 @@
   libXpm,
   libXext,
   libSM,
-  libICE,
+  libice,
   perl,
 }:
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libXpm
     libXext
     libSM
-    libICE
+    libice
     libv4l
   ];
 
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 0cd935aed871..3fb55ff4e6c6 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -8,7 +8,7 @@
   libXt,
   libXaw,
   libSM,
-  libICE,
+  libice,
   libXmu,
   libXext,
   gnuchess,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libXt
     libXaw
     libSM
-    libICE
+    libice
     libXmu
     libXext
     gnuchess
diff --git a/pkgs/by-name/xc/xcircuit/package.nix b/pkgs/by-name/xc/xcircuit/package.nix
index 395eb0787c50..b53f9374c64b 100644
--- a/pkgs/by-name/xc/xcircuit/package.nix
+++ b/pkgs/by-name/xc/xcircuit/package.nix
@@ -11,6 +11,7 @@
   tcl,
   tk,
   xorg,
+  libice,
   zlib,
 }:
 
@@ -48,7 +49,7 @@ stdenv.mkDerivation {
     ghostscript
     xorg.libSM
     xorg.libXt
-    xorg.libICE
+    libice
     xorg.libX11
     xorg.libXpm
     tcl
diff --git a/pkgs/by-name/xs/xspim/package.nix b/pkgs/by-name/xs/xspim/package.nix
index 5cd42efb78ed..8de29d848664 100644
--- a/pkgs/by-name/xs/xspim/package.nix
+++ b/pkgs/by-name/xs/xspim/package.nix
@@ -6,6 +6,7 @@
   bison,
   flex,
   xorg,
+  libice,
 }:
 
 stdenv.mkDerivation {
@@ -24,7 +25,7 @@ stdenv.mkDerivation {
     flex
   ];
   buildInputs = [
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXaw
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 1ac8c7a8218a..2cd9f8aa35b0 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  libice,
   xorgproto,
   luit,
   ncurses,
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
     xorg.libXext
     xorg.libX11
     xorg.libSM
-    xorg.libICE
+    libice
     ncurses
     freetype
     xorg.libXft
diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 4f1c9f4cc498..2f6125950a2a 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -7,6 +7,7 @@
   fontconfig,
   freetype,
   xorg,
+  libice,
 }:
 
 # !!! assert freetype == xorg.freetype
@@ -25,7 +26,7 @@ stdenv.mkDerivation rec {
     expat
     fontconfig
     freetype
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libX11
     xorg.libXext
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index f4dac2209f92..0282b52d3c0f 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -30,7 +30,7 @@
   libpng,
   lcms2,
   libX11,
-  libICE,
+  libice,
   libXext,
   libXrender,
   libXtst,
@@ -277,7 +277,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     giflib
     libX11
-    libICE
+    libice
     libXext
     libXrender
     libXtst
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index ceb2cad30a71..828925f3d326 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -12,7 +12,7 @@
       gcc-unwrapped
       libGL
       xorg.libSM
-      xorg.libICE
+      libice
       xorg.libX11
       xorg.libXau
       xorg.libXdamage
diff --git a/pkgs/development/interpreters/python/manylinux/default.nix b/pkgs/development/interpreters/python/manylinux/default.nix
index 4b7110bab413..9af3f7fc7698 100644
--- a/pkgs/development/interpreters/python/manylinux/default.nix
+++ b/pkgs/development/interpreters/python/manylinux/default.nix
@@ -57,7 +57,7 @@ let
       "libX11.so.6" = xorg.libX11;
       "libXext.so.6" = xorg.libXext;
       "libXrender.so.1" = xorg.libXrender;
-      "libICE.so.6" = xorg.libICE;
+      "libICE.so.6" = libice;
       "libSM.so.6" = xorg.libSM;
       "libGL.so.1" = libGL;
       "libgobject-2.0.so.0" = glib;
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index f101a9c4b4db..230a33fb9cd0 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -16,6 +16,7 @@
   autoconf-archive,
   x11Support ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
   xorg,
+  libice,
 }:
 
 stdenv.mkDerivation rec {
@@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
   buildInputs =
     lib.optionals x11Support [
       xorg.libX11
-      xorg.libICE
+      libice
       xorg.libSM
     ]
     ++ lib.optional enableSystemd systemdMinimal
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 06815ce591d4..89aef1f27893 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -14,6 +14,7 @@
   libdrm,
   udev,
   xorg,
+  libice,
   libxcb,
   libGLU,
   libGL,
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXv
     xorg.libXrandr
     xorg.libSM
-    xorg.libICE
+    libice
     nasm
     libvpx
   ]
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index f3afefdbdc23..a32d8dd2660e 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libice,
   libepoxy,
   libxkbcommon,
   libxml2,
@@ -162,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
   ]
   ++ lib.optionals x11Support [
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libXcomposite
     xorg.libXcursor
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 7d74b997b659..e7b28491bc0f 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -25,6 +25,7 @@
   fribidi,
   harfbuzz,
   xorg,
+  libice,
   libepoxy,
   libxkbcommon,
   libpng,
@@ -141,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-bad
     fribidi
     harfbuzz
-    xorg.libICE
+    libice
     xorg.libSM
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 0ac04ef25c95..7614c125aa63 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -16,7 +16,7 @@
   libglut,
   libGL,
   libGLU,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXaw,
@@ -84,7 +84,7 @@ let
         libglut
         libGL
         libGLU
-        libICE
+        libice
         libSM
         libX11
         libXaw
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index f86a6c0ce751..bd9a8973c1be 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -50,7 +50,7 @@ deployAndroidPackage {
       xorg.libXi
       xorg.libXrender
       xorg.libXtst
-      xorg.libICE
+      libice
       xorg.libSM
       libxkbfile
       libxshmfence
diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 3c63a8ace6fc..a7f09a4cd35a 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -12,7 +12,7 @@
   libdrm,
   libGLU,
   libglvnd,
-  libICE,
+  libice,
   libkrb5,
   libSM,
   libX11,
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     libdrm
     libGLU
     libglvnd
-    libICE
+    libice
     libkrb5
     libSM
     libX11
diff --git a/pkgs/games/speed-dreams/default.nix b/pkgs/games/speed-dreams/default.nix
index 520439b2321b..f79c691d9d4a 100644
--- a/pkgs/games/speed-dreams/default.nix
+++ b/pkgs/games/speed-dreams/default.nix
@@ -13,7 +13,7 @@
   xorgproto,
   libXext,
   libSM,
-  libICE,
+  libice,
   libXi,
   libXt,
   libXrender,
@@ -129,7 +129,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libXext
     libSM
-    libICE
+    libice
     libXi
     libXt
     libXrender
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 611571f016d8..05be5e807ada 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -30,6 +30,7 @@
   x11Support ? true,
   freetype,
   xorg,
+  libice,
   waylandSupport ? true,
   pango,
   wayland,
@@ -132,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals x11Support [
     freetype
     libxfixes
-    xorg.libICE
+    libice
     xorg.libX11
     xorg.libXext
     xorg.libXft
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index be909083a0eb..12f8d5609bcb 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -8,6 +8,7 @@
   makeWrapper,
   perlPackages,
   xorg,
+  libice,
   libcap,
   alsa-lib,
   glib,
@@ -140,7 +141,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optional jackaudioSupport libjack2
     ++ lib.optionals x11Support [
-      xorg.libICE
+      libice
       xorg.libSM
       xorg.libX11
       xorg.libXi
