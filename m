From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] libICE: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:24 +0000
Message-ID: <486994.patch.bf63af185150@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/bf63af185150edc32030b0ebe7cc8bf08563a67c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/jetbrains/ides/rider.nix          | 4 ++--
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 .../applications/graphics/unigine-superposition/default.nix | 6 +++---
 pkgs/applications/misc/avalonia-ilspy/default.nix           | 4 ++--
 .../networking/instant-messengers/pidgin/default.nix        | 4 ++--
 pkgs/applications/window-managers/ion-3/default.nix         | 4 ++--
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix         | 4 ++--
 pkgs/by-name/af/afterstep/package.nix                       | 4 ++--
 pkgs/by-name/at/ataripp/package.nix                         | 4 ++--
 pkgs/by-name/av/avalonia/package.nix                        | 4 ++--
 pkgs/by-name/bu/budgie-session/package.nix                  | 4 ++--
 pkgs/by-name/ds/dssi/package.nix                            | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                        | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/freeglut/package.nix                        | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                          | 4 ++--
 pkgs/by-name/gk/gkrellm/package.nix                         | 4 ++--
 pkgs/by-name/gn/gnome-session/package.nix                   | 4 ++--
 pkgs/by-name/gr/gravit/package.nix                          | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/in/input-leap/package.nix                      | 4 ++--
 pkgs/by-name/li/libmatchbox/package.nix                     | 4 ++--
 pkgs/by-name/li/libxfce4ui/package.nix                      | 4 ++--
 pkgs/by-name/li/lincity/package.nix                         | 4 ++--
 pkgs/by-name/li/lirc/package.nix                            | 4 ++--
 pkgs/by-name/lm/lms/package.nix                             | 4 ++--
 pkgs/by-name/lu/lunacy/package.nix                          | 6 +++---
 pkgs/by-name/lw/lwm/package.nix                             | 4 ++--
 pkgs/by-name/mc/mc/package.nix                              | 4 ++--
 pkgs/by-name/mu/muse-sounds-manager/package.nix             | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                        | 4 ++--
 pkgs/by-name/op/openbox/package.nix                         | 4 ++--
 pkgs/by-name/op/openscad-unstable/package.nix               | 4 ++--
 pkgs/by-name/pi/pixieditor/package.nix                      | 4 ++--
 pkgs/by-name/po/povray/package.nix                          | 4 ++--
 pkgs/by-name/ri/rigsofrods-bin/package.nix                  | 4 ++--
 pkgs/by-name/ry/ryubing/package.nix                         | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/se/segger-ozone/package.nix                    | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sp/space-station-14-launcher/package.nix       | 4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix                    | 6 +++---
 pkgs/by-name/sp/spideroak/package.nix                       | 4 ++--
 pkgs/by-name/su/survex/package.nix                          | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/tk/tkmm/package.nix                            | 4 ++--
 pkgs/by-name/to/torcs/package.nix                           | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wi/widelands/package.nix                       | 4 ++--
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/development/tools/rgp/default.nix                      | 4 ++--
 pkgs/top-level/aliases.nix                                  | 1 +
 pkgs/top-level/all-packages.nix                             | 1 -
 62 files changed, 124 insertions(+), 124 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index 44489af09de8..50cfc05d442b 100644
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
index 3b200ed30ac1..0819fa6eec58 100644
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
@@ -61,7 +61,7 @@ let
       libXrandr
       mailspring
       libX11
-      libICE
+      libice
       libXrender
     ];
 
@@ -118,7 +118,7 @@ buildFHSEnv {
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
index a71585cad7df..ae6be2c9f6f8 100644
--- a/pkgs/by-name/af/afterstep/package.nix
+++ b/pkgs/by-name/af/afterstep/package.nix
@@ -6,7 +6,7 @@
   dbus,
   fltk_1_3,
   gtk2,
-  libICE,
+  libice,
   libSM,
   libtiff,
   pkg-config,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     fltk_1_3
     gtk2
-    libICE
+    libice
     libSM
     libtiff
   ];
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
index 19a69b17e4aa..91b034e30935 100644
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
@@ -81,7 +81,7 @@ stdenvNoCC.mkDerivation (
         patchShebangs build.sh
 
         substituteInPlace src/Avalonia.X11/ICELib.cs \
-          --replace-fail '"libICE.so.6"' '"${lib.getLib libICE}/lib/libICE.so.6"'
+          --replace-fail '"libICE.so.6"' '"${lib.getLib libice}/lib/libICE.so.6"'
         substituteInPlace src/Avalonia.X11/SMLib.cs \
           --replace-fail '"libSM.so.6"' '"${lib.getLib libSM}/lib/libSM.so.6"'
         substituteInPlace src/Avalonia.X11/XLib.cs \
diff --git a/pkgs/by-name/bu/budgie-session/package.nix b/pkgs/by-name/bu/budgie-session/package.nix
index 2aae236f1527..91f0d2e8f4ef 100644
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
index 62511cc4c77b..f5e3346869c6 100644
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
@@ -242,7 +242,7 @@ let
       libPath = lib.makeLibraryPath [
         alsa-lib
         libGL
-        libICE
+        libice
         libSM
         libX11
         libXcursor
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 19a427320bac..5aa12632fa24 100644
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
index 8227890003a2..fc0a26c62f5b 100644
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
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     sbcl
     libX11
     libXpm
-    libICE
+    libice
     libSM
     libXt
     libXau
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
index ea3216dba79a..65fbc8617a6d 100644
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
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     lua5
     libpng
     libSM
-    libICE
+    libice
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index afb7e2c9256f..1ece972fb293 100644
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
@@ -39,7 +39,7 @@ let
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
index ddec31d3fbb3..8175a34c6be6 100644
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
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index 329d388aec42..06602e4c7140 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   curl,
-  libICE,
+  libice,
   libSM,
   libX11,
   libXdmcp,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libXrandr
     libXdmcp
-    libICE
+    libice
     libSM
   ]
   ++ lib.optionals withLibei [
diff --git a/pkgs/by-name/li/libmatchbox/package.nix b/pkgs/by-name/li/libmatchbox/package.nix
index 70ec8514213b..9eedb7d2d29d 100644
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
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index b399b8c0427c..8fc10d7d4efa 100644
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
index 093043be1999..de64ba4945da 100644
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
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
index 9b0e35b1a75b..320f552cfd59 100644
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
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index 96a032e8bdba..a5a6686212b0 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -18,7 +18,7 @@
   libadwaita,
   libxcvt,
   libGL,
-  libICE,
+  libice,
   libX11,
   libXcomposite,
   libXcursor,
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-protocols
     # X11 client
     gtk4
-    libICE
+    libice
     libX11
     libXcomposite
     libXcursor
diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index 8281275cb594..43165e61013e 100644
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
index 5e6d54e1a958..0f3aa7f17b86 100644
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
       libxdmcp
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
index 21e0d65489b6..59bcc5f8ae2b 100644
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
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index 40417d0004a7..f8f618939b7a 100644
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
index e19359c316e5..283bbdd5163a 100644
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
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
     libXext
     libXi
-    libICE
+    libice
     libSM
     libXt
     libXmu
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index d2b30d91ea90..acfead7e6445 100644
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
@@ -87,7 +87,7 @@ buildDotnetModule rec {
     freetype
     glib
     libX11
-    libICE
+    libice
     libSM
     libXi
     libXcursor
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 9db2623d7374..ab98d7487b11 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -12,7 +12,7 @@
   xorgproto,
   libXext,
   libSM,
-  libICE,
+  libice,
   libXi,
   libXt,
   libXrender,
@@ -52,7 +52,7 @@ let
     libXrandr
     libXext
     libSM
-    libICE
+    libice
     libXi
     libXt
     libXrender
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libXext
     libSM
-    libICE
+    libice
     libXi
     libXt
     libXrender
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
index e74af9de4eed..9e6936c07593 100644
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
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
     libselinux
     libsepol
-    libICE
+    libice
     libSM
     libX11
     libXi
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
index b3e79ea0b51e..9a3d073ecf0f 100644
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
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libXext
     libSM
-    libICE
+    libice
     libXi
     libXt
     libXrender
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 772503549fea..8ebcd2d8f169 100644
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
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 05baac58554b..da1548151586 100644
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
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXpm
     libXext
     libSM
-    libICE
+    libice
     libv4l
   ];
 
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 2d6e349927c9..d5c7225f61bb 100644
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
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXt
     libXaw
     libSM
-    libICE
+    libice
     libXmu
     libXext
     gnuchess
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
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 3788b865dcbc..97e6a16620bc 100644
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
diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 007fe6c050f4..090a2eaccd80 100644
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0b24afe7142b..b358ae783e2b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -976,6 +976,7 @@ mapAliases {
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
+  libICE = libice; # Added 2026-02-04
   libiconv-darwin = throw "'libiconv-darwin' has been renamed to/replaced by 'darwin.libiconv'"; # Converted to throw 2025-10-27
   libixp_hg = throw "'libixp_hg' has been renamed to/replaced by 'libixp'"; # Converted to throw 2025-10-27
   libkkc = throw "'libkkc' has been removed due to lack of maintenance. Consider using anthy instead"; # Added 2025-08-28
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bdf346810f3..e62432ccf845 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8820,7 +8820,6 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  libICE = libice;
   libpthreadstubs = libpthread-stubs;
   libSM = libsm;
   libX11 = libx11;
