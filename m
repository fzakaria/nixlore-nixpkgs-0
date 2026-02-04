From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] libSM: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:26 +0000
Message-ID: <486994.patch.03c297aea5ce@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/03c297aea5ce45e1f6b009d52188d359e992b9c8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/jetbrains/ides/rider.nix          | 4 ++--
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/emulators/kega-fusion/default.nix         | 4 ++--
 .../applications/graphics/unigine-superposition/default.nix | 6 +++---
 pkgs/applications/misc/avalonia-ilspy/default.nix           | 4 ++--
 pkgs/applications/misc/googleearth-pro/default.nix          | 4 ++--
 .../networking/instant-messengers/pidgin/default.nix        | 4 ++--
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/science/misc/gplates/default.nix          | 4 ++--
 pkgs/applications/window-managers/ion-3/default.nix         | 4 ++--
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix         | 4 ++--
 pkgs/by-name/af/afterstep/package.nix                       | 4 ++--
 pkgs/by-name/at/ataripp/package.nix                         | 4 ++--
 pkgs/by-name/av/avalonia/package.nix                        | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix           | 4 ++--
 pkgs/by-name/dr/dreamchess/package.nix                      | 4 ++--
 pkgs/by-name/ds/dssi/package.nix                            | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                        | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/freewheeling/package.nix                    | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/gk/gkrellm/package.nix                         | 4 ++--
 pkgs/by-name/gr/gravit/package.nix                          | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/in/input-leap/package.nix                      | 4 ++--
 pkgs/by-name/li/libxfce4ui/package.nix                      | 4 ++--
 pkgs/by-name/li/lincity/package.nix                         | 4 ++--
 pkgs/by-name/li/lirc/package.nix                            | 4 ++--
 pkgs/by-name/lm/lms/package.nix                             | 4 ++--
 pkgs/by-name/lu/lunacy/package.nix                          | 6 +++---
 pkgs/by-name/lw/lwm/package.nix                             | 4 ++--
 pkgs/by-name/me/mediainfo-gui/package.nix                   | 4 ++--
 pkgs/by-name/mu/muse-sounds-manager/package.nix             | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                        | 4 ++--
 pkgs/by-name/no/notion/package.nix                          | 4 ++--
 pkgs/by-name/ob/obconf/package.nix                          | 4 ++--
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/op/openscad-unstable/package.nix               | 4 ++--
 pkgs/by-name/pi/pixieditor/package.nix                      | 4 ++--
 pkgs/by-name/pl/plib/package.nix                            | 4 ++--
 pkgs/by-name/po/povray/package.nix                          | 4 ++--
 pkgs/by-name/ri/rigsofrods-bin/package.nix                  | 4 ++--
 pkgs/by-name/ro/rox-filer/package.nix                       | 4 ++--
 pkgs/by-name/rp/rpcs3/package.nix                           | 4 ++--
 pkgs/by-name/ru/runescape/package.nix                       | 6 +++---
 pkgs/by-name/ry/ryubing/package.nix                         | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/se/segger-ozone/package.nix                    | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sl/slop/package.nix                            | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix       | 4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix                    | 6 +++---
 pkgs/by-name/sp/spideroak/package.nix                       | 4 ++--
 pkgs/by-name/su/superTux/package.nix                        | 4 ++--
 pkgs/by-name/su/supercell-wx/package.nix                    | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/sy/synaesthesia/package.nix                    | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/tk/tkmm/package.nix                            | 4 ++--
 pkgs/by-name/to/torcs/package.nix                           | 4 ++--
 pkgs/by-name/tr/transcribe/package.nix                      | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vl/vlc/package.nix                             | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wi/widelands/package.nix                       | 4 ++--
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/wx/wxGTK31/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix                   | 4 ++--
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xp/xpilot-ng/package.nix                       | 4 ++--
 pkgs/by-name/ya/yabasic/package.nix                         | 4 ++--
 pkgs/desktops/lxqt/obconf-qt/default.nix                    | 4 ++--
 pkgs/desktops/mate/mate-session-manager/default.nix         | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/development/python-modules/wxpython/4.2.nix            | 4 ++--
 pkgs/development/tools/rgp/default.nix                      | 4 ++--
 pkgs/games/dwarf-fortress/unfuck.nix                        | 4 ++--
 pkgs/top-level/aliases.nix                                  | 1 +
 pkgs/top-level/all-packages.nix                             | 1 -
 88 files changed, 177 insertions(+), 177 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 50cfc05d442b..c7db457d1740 100644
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
   libxcb-keysyms,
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
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 0819fa6eec58..78ddf8f4edae 100644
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
@@ -54,7 +54,7 @@ let
       qtquickcontrols2
       libXinerama
       libxcb
-      libSM
+      libsm
       libXi
       libglvnd
       libXext
@@ -111,7 +111,7 @@ buildFHSEnv {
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
index f886c4942f29..0b476660c585 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -6,7 +6,7 @@
   glib,
   libGL,
   libGLU,
-  libSM,
+  libsm,
 
   libXcomposite,
   libXi,
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     gst_all_1.gstreamer
     libGL
     libGLU
-    libSM
+    libsm
     libX11
     libXcomposite
     libXi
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
index 7ab61b6a91c1..446ba3f40a64 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -13,7 +13,7 @@
   libXext,
   libXdamage,
   libXtst,
-  libSM,
+  libsm,
   libXfixes,
   coreutils,
   wrapQtAppsHook,
@@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
         libXext
         libXdamage
         libXtst
-        libSM
+        libsm
         libXfixes
         dbus
         icu63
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
index ae6be2c9f6f8..22e30b1905a7 100644
--- a/pkgs/by-name/af/afterstep/package.nix
+++ b/pkgs/by-name/af/afterstep/package.nix
@@ -7,7 +7,7 @@
   fltk_1_3,
   gtk2,
   libice,
-  libSM,
+  libsm,
   libtiff,
   pkg-config,
 }:
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     fltk_1_3
     gtk2
     libice
-    libSM
+    libsm
     libtiff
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
index 91b034e30935..3c18fc19fd7a 100644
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
@@ -83,7 +83,7 @@ stdenvNoCC.mkDerivation (
         substituteInPlace src/Avalonia.X11/ICELib.cs \
           --replace-fail '"libICE.so.6"' '"${lib.getLib libice}/lib/libICE.so.6"'
         substituteInPlace src/Avalonia.X11/SMLib.cs \
-          --replace-fail '"libSM.so.6"' '"${lib.getLib libSM}/lib/libSM.so.6"'
+          --replace-fail '"libSM.so.6"' '"${lib.getLib libsm}/lib/libSM.so.6"'
         substituteInPlace src/Avalonia.X11/XLib.cs \
           --replace-fail '"libX11.so.6"' '"${lib.getLib libX11}/lib/libX11.so.6"' \
           --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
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
index 6862666c8980..dca3b4a027d8 100644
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
index d2e70a0beefa..96d3f75d26b1 100644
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
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
     imlib2
-    libSM
+    libsm
     libXcomposite
     libXdamage
     libXext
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
index f5e3346869c6..e8893ae7f1ae 100644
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
@@ -243,7 +243,7 @@ let
         alsa-lib
         libGL
         libice
-        libSM
+        libsm
         libX11
         libXcursor
         libXext
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 5aa12632fa24..055af0bbdb2c 100644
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
index fc0a26c62f5b..3f76a5ff11a6 100644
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
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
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
 
diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
index 65fbc8617a6d..7b04fa94285a 100644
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
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL_image
     lua5
     libpng
-    libSM
+    libsm
     libice
   ];
 
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 1ece972fb293..776493e07b5a 100644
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
@@ -38,7 +38,7 @@ let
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
index 18a761b7d59a..bfa10432754d 100644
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
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index 06602e4c7140..1432e0a04cc2 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -5,7 +5,7 @@
   cmake,
   curl,
   libice,
-  libSM,
+  libsm,
   libX11,
   libXdmcp,
   libXext,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXdmcp
     libice
-    libSM
+    libsm
   ]
   ++ lib.optionals withLibei [
     libei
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
index 8fc10d7d4efa..3082377791e9 100644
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
index de64ba4945da..6320250049e2 100644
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
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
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
index a4fc48ff37be..b070d0e0a709 100644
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
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index a5a6686212b0..f52fdde8852a 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -49,7 +49,7 @@
   pipewire,
   libgudev,
   libwacom,
-  libSM,
+  libsm,
   xwayland,
   mesa-gl-headers,
   meson,
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     libinput
     libstartup_notification
     libwacom
-    libSM
+    libsm
     colord
     lcms2
     pango
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index b53dcd200445..fd823a4bd993 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   gettext,
   groff,
-  libSM,
+  libsm,
   libX11,
   libXext,
   libXft,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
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
index 43165e61013e..4a07ba73ae84 100644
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
index 0f3aa7f17b86..4340ae1f6002 100644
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
       libxdmcp
       libice
-      libSM
+      libsm
       wayland
       wayland-protocols
       qtwayland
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
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index 2471a673c5c6..85cd87d474a9 100644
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
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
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
diff --git a/pkgs/by-name/ro/rox-filer/package.nix b/pkgs/by-name/ro/rox-filer/package.nix
index 5e362ccdaef9..38691d8cc796 100644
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
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     gtk2
     shared-mime-info
-    libSM
+    libsm
   ];
 
   env = {
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index b192f4ccfb7d..e9d92c320dd3 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -12,7 +12,7 @@
   vulkan-headers,
   vulkan-loader,
   libpng,
-  libSM,
+  libsm,
   ffmpeg,
   libevdev,
   libusb1,
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
     sdl3
     flatbuffers
     llvm_18
-    libSM
+    libsm
     opencv.cxxdev
     cubeb
     miniupnpc
diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index f45dbb9458dc..8b357475ebf1 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -12,7 +12,7 @@
   gtk2-x11,
   libGL,
   libpulseaudio,
-  libSM,
+  libsm,
   libXxf86vm,
   libx11,
   openssl_1_1,
@@ -48,7 +48,7 @@ let
       glib
       glibc
       gtk2-x11
-      libSM
+      libsm
       libXxf86vm
       libx11
       openssl_1_1
@@ -123,7 +123,7 @@ buildFHSEnv {
     gtk2-x11
     libGL
     libpulseaudio
-    libSM
+    libsm
     libXxf86vm
     libx11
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
index 59bcc5f8ae2b..a10d428f773c 100644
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
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index f8f618939b7a..3eba28100d6d 100644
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
index 283bbdd5163a..101230bf241d 100644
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
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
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
index acfead7e6445..55b9cf96b391 100644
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
@@ -88,7 +88,7 @@ buildDotnetModule rec {
     glib
     libX11
     libice
-    libSM
+    libsm
     libXi
     libXcursor
     libXext
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index ab98d7487b11..936b3547b319 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -11,7 +11,7 @@
   libXrandr,
   xorgproto,
   libXext,
-  libSM,
+  libsm,
   libice,
   libXi,
   libXt,
@@ -51,7 +51,7 @@ let
     freealut
     libXrandr
     libXext
-    libSM
+    libsm
     libice
     libXi
     libXt
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     xorgproto
     libXext
-    libSM
+    libsm
     libice
     libXi
     libXt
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
diff --git a/pkgs/by-name/su/superTux/package.nix b/pkgs/by-name/su/superTux/package.nix
index 4055f7323f60..472ffd65ed0a 100644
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
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     SDL2
     SDL2_image
-    libSM
+    libsm
     libXext
     libpng
     freetype
diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 34e274c8c2c0..9631281f6046 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -21,7 +21,7 @@
   glm,
   gtest,
   howard-hinnant-date,
-  libSM,
+  libsm,
   libcpr,
   libpng,
   onetbb,
@@ -134,7 +134,7 @@ buildStdenv.mkDerivation (finalAttrs: {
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
index f4e14474bca4..9defac42f914 100644
--- a/pkgs/by-name/sy/synaesthesia/package.nix
+++ b/pkgs/by-name/sy/synaesthesia/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   SDL,
   pkg-config,
-  libSM,
+  libsm,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "synaesthesia";
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL
-    libSM
+    libsm
   ];
 
   meta = {
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 9e6936c07593..c7ab360d0e81 100644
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
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libselinux
     libsepol
     libice
-    libSM
+    libsm
     libX11
     libXi
     libXtst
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
index 9a3d073ecf0f..7912a04c0d88 100644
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
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     xorgproto
     libXext
-    libSM
+    libsm
     libice
     libXi
     libXt
diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index bbb95e135321..ae8f70a66568 100644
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
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 8ebcd2d8f169..22eda1bbf2cd 100644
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
index 0b2710129526..2ad8eba462cc 100644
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
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index 5957a5c73210..9fd4bf665814 100644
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
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     gtk3
-    libSM
+    libsm
     libXinerama
     libXtst
     libXxf86vm
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index c820a2e39f92..b7bf1124e034 100644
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
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index da1548151586..6e9e1c0e6067 100644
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
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXaw
     libXpm
     libXext
-    libSM
+    libsm
     libice
     libv4l
   ];
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index d5c7225f61bb..c0fb2a389fff 100644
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
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libXt
     libXaw
-    libSM
+    libsm
     libice
     libXmu
     libXext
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
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 97e6a16620bc..137857b8c1df 100644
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
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 46b7601844df..8802cb45a94b 100644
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
index 090a2eaccd80..12f751a208b3 100644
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cd4b7dc077f1..c5e5957fba97 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1004,6 +1004,7 @@ mapAliases {
   librewolf-wayland = throw "'librewolf-wayland' has been renamed to/replaced by 'librewolf'"; # Converted to throw 2025-10-27
   librtlsdr = throw "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'"; # Converted to throw 2025-10-27
   libsForQt515 = throw "'libsForQt515' has been renamed to/replaced by 'libsForQt5'"; # Converted to throw 2025-10-27
+  libSM = libsm; # Added 2026-02-04
   libsmartcols = warnAlias "'util-linux' should be used instead of 'libsmartcols'" util-linux; # Added 2025-09-03
   libsoup = throw "'libsoup' has been renamed to/replaced by 'libsoup_2_4'"; # Converted to throw 2025-10-27
   libtap = throw "libtap has been removed, as it was unused and deprecated by its author in favour of cmocka"; # Added 2025-09-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60c39ede5e3e..c518224423a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8820,7 +8820,6 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  libSM = libsm;
   libX11 = libx11;
   libXau = libxau;
   libXaw = libxaw;
