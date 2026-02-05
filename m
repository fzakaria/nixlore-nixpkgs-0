From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/31] various: rename references from libXxf86vm to libxxf86vm
Date: Thu, 05 Feb 2026 21:16:23 +0000
Message-ID: <487427.patch.e5ff6c385deb@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/e5ff6c385deb16b872b5f26f4d1c0a3ea4e959f1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/misc/redshift/default.nix             | 4 ++--
 pkgs/applications/misc/sweethome3d/linux.nix            | 4 ++--
 pkgs/applications/video/mythtv/default.nix              | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                      | 4 ++--
 pkgs/by-name/al/alienarena/package.nix                  | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                   | 4 ++--
 pkgs/by-name/as/aseprite/package.nix                    | 4 ++--
 pkgs/by-name/ba/baudline/package.nix                    | 4 ++--
 pkgs/by-name/be/bepass/package.nix                      | 4 ++--
 pkgs/by-name/bl/blender/package.nix                     | 4 ++--
 pkgs/by-name/ci/cinelerra/package.nix                   | 4 ++--
 pkgs/by-name/cl/clipqr/package.nix                      | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                   | 4 ++--
 pkgs/by-name/da/daggerfall-unity/package.nix            | 4 ++--
 pkgs/by-name/da/darktile/package.nix                    | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix       | 4 ++--
 pkgs/by-name/ea/eaglemode/package.nix                   | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix              | 4 ++--
 pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix | 4 ++--
 pkgs/by-name/ed/edopro/package.nix                      | 6 +++---
 pkgs/by-name/em/emulsion/package.nix                    | 4 ++--
 pkgs/by-name/fr/freeglut/package.nix                    | 4 ++--
 pkgs/by-name/fr/freepv/package.nix                      | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                        | 4 ++--
 pkgs/by-name/gc/gcs/package.nix                         | 4 ++--
 pkgs/by-name/ge/geogebra/package.nix                    | 2 +-
 pkgs/by-name/gl/glfw3/package.nix                       | 4 ++--
 pkgs/by-name/ha/hax11/package.nix                       | 4 ++--
 pkgs/by-name/jo/josm/package.nix                        | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                    | 4 ++--
 pkgs/by-name/li/lightlocker/package.nix                 | 4 ++--
 pkgs/by-name/li/linux-wallpaperengine/package.nix       | 4 ++--
 pkgs/by-name/ne/netbird/package.nix                     | 4 ++--
 pkgs/by-name/ne/nexuiz/package.nix                      | 4 ++--
 pkgs/by-name/no/noriskclient-launcher/package.nix       | 4 ++--
 pkgs/by-name/oc/ocelot-desktop/package.nix              | 4 ++--
 pkgs/by-name/op/openjfx/package.nix                     | 4 ++--
 pkgs/by-name/op/openxr-loader/package.nix               | 4 ++--
 pkgs/by-name/po/polyglot/package.nix                    | 4 ++--
 pkgs/by-name/po/portablemc/package.nix                  | 4 ++--
 pkgs/by-name/pr/prismlauncher/package.nix               | 4 ++--
 pkgs/by-name/qu/quake3e/package.nix                     | 8 ++++----
 pkgs/by-name/re/retroarch-bare/package.nix              | 4 ++--
 pkgs/by-name/ru/runescape/package.nix                   | 6 +++---
 pkgs/by-name/sp/speed-dreams/package.nix                | 6 +++---
 pkgs/by-name/to/todesk/package.nix                      | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                    | 4 ++--
 pkgs/by-name/un/unciv/package.nix                       | 4 ++--
 pkgs/by-name/ur/urbanterror/package.nix                 | 4 ++--
 pkgs/by-name/va/vatprism/package.nix                    | 4 ++--
 pkgs/by-name/wx/wxGTK31/package.nix                     | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                     | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix               | 4 ++--
 pkgs/by-name/xc/xcalib/package.nix                      | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                     | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                       | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                        | 4 ++--
 pkgs/by-name/ze/zesarux/package.nix                     | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix    | 4 ++--
 pkgs/development/libraries/allegro/5.nix                | 4 ++--
 pkgs/development/libraries/allegro/default.nix          | 4 ++--
 pkgs/development/libraries/irrlicht/default.nix         | 4 ++--
 pkgs/development/libraries/ogre/default.nix             | 4 ++--
 pkgs/development/python-modules/wxpython/4.2.nix        | 4 ++--
 pkgs/games/xonotic/default.nix                          | 4 ++--
 pkgs/os-specific/linux/nvidia-x11/settings.nix          | 4 ++--
 67 files changed, 138 insertions(+), 138 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 5920f8e351bd..ef12052d6c91 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -24,7 +24,7 @@
   withDrm ? stdenv.hostPlatform.isLinux,
   libdrm,
   withVidmode ? stdenv.hostPlatform.isLinux,
-  libXxf86vm,
+  libxxf86vm,
 
   withGeolocation ? true,
   withCoreLocation ? withGeolocation && stdenv.hostPlatform.isDarwin,
@@ -88,7 +88,7 @@ let
       ++ lib.optional withRandr libxcb
       ++ lib.optional withGeoclue geoclue
       ++ lib.optional withDrm libdrm
-      ++ lib.optional withVidmode libXxf86vm
+      ++ lib.optional withVidmode libxxf86vm
       ++ lib.optional withAppIndicator (
         if (pname != "gammastep") then libappindicator else libayatana-appindicator
       );
diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index 46f24c071cf9..c76a9d54ca18 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -11,7 +11,7 @@
   gsettings-desktop-schemas,
   p7zip,
   autoPatchelfHook,
-  libXxf86vm,
+  libxxf86vm,
   libGL,
   copyDesktopItems,
 
@@ -96,7 +96,7 @@ stdenv.mkDerivation {
     p7zip
     gtk3
     gsettings-desktop-schemas
-    libXxf86vm
+    libxxf86vm
   ];
 
   # upstream targets Java 7 by default
diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index eb1b2f232bbd..483bf8df6d3b 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -24,7 +24,7 @@
   libxrandr,
   libxvmc,
   libxinerama,
-  libXxf86vm,
+  libxxf86vm,
   libxmu,
   yasm,
   libuuid,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     libxvmc
     libxmu
     libxinerama
-    libXxf86vm
+    libxxf86vm
     libxmu
     libuuid
     taglib
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index bdb5e6585fbd..825d3dbe8c95 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -10,7 +10,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   go-licenses,
   pkg-config,
   zip,
@@ -43,7 +43,7 @@ buildGoModule rec {
     libxi
     libxinerama
     libxrandr
-    libXxf86vm
+    libxxf86vm
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/al/alienarena/package.nix b/pkgs/by-name/al/alienarena/package.nix
index 76cd010c3146..7bd034f88a31 100644
--- a/pkgs/by-name/al/alienarena/package.nix
+++ b/pkgs/by-name/al/alienarena/package.nix
@@ -8,7 +8,7 @@
   libogg,
   libvorbis,
   libx11,
-  libXxf86vm,
+  libxxf86vm,
   openal,
   pkg-config,
   stdenv,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libogg
     libvorbis
     libx11
-    libXxf86vm
+    libxxf86vm
     openal
   ];
 
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 4add936cce37..2b04d47a936b 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -4,7 +4,7 @@
   jam,
   unzip,
   libx11,
-  libXxf86vm,
+  libxxf86vm,
   libxrandr,
   libxinerama,
   libxrender,
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libpng
     libx11
-    libXxf86vm
+    libxxf86vm
     libxrandr
     libxinerama
     libxext
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 02c573cfa6c4..4c3ead38f4e8 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -21,7 +21,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXxf86vm,
+  libxxf86vm,
   libxcb,
   libxrandr,
   ninja,
@@ -91,7 +91,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxi
-    libXxf86vm
+    libxxf86vm
     libxcb
     libxrandr
     pcre2
diff --git a/pkgs/by-name/ba/baudline/package.nix b/pkgs/by-name/ba/baudline/package.nix
index ceb2e830f23d..5c7efbe4cc95 100644
--- a/pkgs/by-name/ba/baudline/package.nix
+++ b/pkgs/by-name/ba/baudline/package.nix
@@ -6,7 +6,7 @@
   libxt,
   libx11,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   libjack2,
   makeWrapper,
 }:
@@ -17,7 +17,7 @@ let
     libxt
     libx11
     libxext
-    libXxf86vm
+    libxxf86vm
     libjack2
   ];
 in
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index 149073b69ac2..145f5a99b4a8 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -11,7 +11,7 @@
   libxinerama,
   xinput,
   libxi,
-  libXxf86vm,
+  libxxf86vm,
 }:
 buildGoModule rec {
   pname = "bepass";
@@ -39,7 +39,7 @@ buildGoModule rec {
     libxinerama
     libxi
     xinput
-    libXxf86vm
+    libxxf86vm
   ];
 
   ldflags = [
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 05318f6da2e8..892c28d1c530 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -32,7 +32,7 @@
   libxext,
   libxi,
   libxrender,
-  libXxf86vm,
+  libxxf86vm,
   libdecor,
   libepoxy,
   libffi,
@@ -284,7 +284,7 @@ stdenv'.mkDerivation (finalAttrs: {
         libxext
         libxi
         libxrender
-        libXxf86vm
+        libxxf86vm
         openal
         openxr-loader
       ]
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index 9f5ac21fb22a..89efbd0a8de3 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -26,7 +26,7 @@
   gettext,
   openexr,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   libxv,
   libxi,
   libx11,
@@ -97,7 +97,7 @@ stdenv.mkDerivation {
     gettext
     openexr
     libxext
-    libXxf86vm
+    libxxf86vm
     libxv
     libxi
     libx11
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index 2c2a1f74465d..e5b731968d59 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -10,7 +10,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   makeDesktopItem,
   libgbm,
   pkg-config,
@@ -43,7 +43,7 @@ buildGoModule rec {
     libxi
     libxinerama
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libgbm
   ];
 
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index aa053b1c23dc..8133d140a201 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -15,7 +15,7 @@
   libxkbcommon,
   libxrandr,
   libxscrnsaver,
-  libXxf86vm,
+  libxxf86vm,
   udev,
   vulkan-loader, # (not used by default, enable in settings menu)
   wayland, # (not used by default, enable with SDL_VIDEODRIVER=wayland - doesn't support HiDPI)
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libxrandr
     libxscrnsaver
-    libXxf86vm
+    libxxf86vm
     udev
     vulkan-loader
     wayland
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 34300c052402..565f9c9b3703 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -11,7 +11,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libpulseaudio,
   libudev0-shim,
   makeDesktopItem,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libpulseaudio
     libudev0-shim
     vulkan-loader
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index a76904425ec9..4bdde9305925 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -8,7 +8,7 @@
   libxinerama,
   libxi,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   libGL,
   nixosTests,
   buildGoModule,
@@ -36,7 +36,7 @@ buildGoModule rec {
     libxinerama
     libxi
     libxext
-    libXxf86vm
+    libxxf86vm
     libGL
   ];
 
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 5f8e8f2bed53..78a2f375b132 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -21,7 +21,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libao,
   libpthread-stubs,
   libpulseaudio,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libao
     libpthread-stubs
     libpulseaudio
diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index 2fae0af61801..312ac01b2eb9 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -14,7 +14,7 @@
   glib,
   gtk3,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   poppler,
   vlc,
   ghostscript,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     glib
     gtk3
-    libXxf86vm
+    libxxf86vm
     libxext
     poppler
     vlc
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index ee9434af2607..be6ae208c849 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -27,7 +27,7 @@
   libxmp,
   libxrandr,
   libxscrnsaver,
-  libXxf86vm,
+  libxxf86vm,
   mpg123,
   nlohmann_json,
   opusfile,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxrandr
     libxscrnsaver
-    libXxf86vm
+    libxxf86vm
     libdecor
   ];
 
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index c6fd4194603b..9b0d051ac310 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -5,7 +5,7 @@
   gradle_9,
   jdk25,
   wrapGAppsHook3,
-  libXxf86vm,
+  libxxf86vm,
   libxtst,
   libglvnd,
   glib,
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
     makeWrapper $out/share/ed-odyssey-materials-helper/bin/Elite\ Dangerous\ Odyssey\ Materials\ Helper $out/bin/ed-odyssey-materials-helper \
       --prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
-          libXxf86vm
+          libxxf86vm
           glib
           libxtst
           libglvnd
diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index c9647bdf2274..de7b73e63a7a 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -27,7 +27,7 @@
   libvorbis,
   libx11,
   libxkbcommon,
-  libXxf86vm,
+  libxxf86vm,
   mono,
   nlohmann_json,
   openal,
@@ -88,7 +88,7 @@ let
       libGLU
       libx11
       libxkbcommon
-      libXxf86vm
+      libxxf86vm
       wayland
     ];
 
@@ -279,7 +279,7 @@ let
             libGL
             libx11
             libxkbcommon
-            libXxf86vm
+            libxxf86vm
             sqlite
             wayland
             egl-wayland
diff --git a/pkgs/by-name/em/emulsion/package.nix b/pkgs/by-name/em/emulsion/package.nix
index 862c1e65ba1c..6c230a9456ac 100644
--- a/pkgs/by-name/em/emulsion/package.nix
+++ b/pkgs/by-name/em/emulsion/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxi,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libxcb,
   libxkbcommon,
   wayland,
@@ -24,7 +24,7 @@ let
     libxcursor
     libxi
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libxcb
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index ed7a2faa8bb1..047ff3810142 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -6,7 +6,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libGLX,
   libGLU,
   cmake,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libGLU
   ];
 
diff --git a/pkgs/by-name/fr/freepv/package.nix b/pkgs/by-name/fr/freepv/package.nix
index c68cc08ec584..8ccd3ff08afc 100644
--- a/pkgs/by-name/fr/freepv/package.nix
+++ b/pkgs/by-name/fr/freepv/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxml2,
   libpng,
-  libXxf86vm,
+  libxxf86vm,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxml2
     libpng
-    libXxf86vm
+    libxxf86vm
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index d9614c7d069f..6599037f632f 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -9,7 +9,7 @@
   libxinerama,
   libxi,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   pkg-config,
 }:
 
@@ -37,7 +37,7 @@ buildGoModule rec {
     libxinerama
     libxi
     libxrandr
-    libXxf86vm
+    libxxf86vm
   ];
 
   doCheck = false;
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index a36be59315a1..6fba672a3fe6 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -11,7 +11,7 @@
   libxrandr,
   libxinerama,
   libxi,
-  libXxf86vm,
+  libxxf86vm,
   mupdf,
   fontconfig,
   freetype,
@@ -47,7 +47,7 @@ buildGoModule rec {
     libxrandr
     libxinerama
     libxi
-    libXxf86vm
+    libxxf86vm
     fontconfig
     freetype
   ];
diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index 2c4b3610c3f5..30e47e5149f9 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -86,7 +86,7 @@ let
     installPhase = ''
       install -D geogebra/* -t "$out/libexec/geogebra/"
 
-      # The bundled jogl (required for 3D graphics) links to libXxf86vm, and loads libGL at runtime
+      # The bundled jogl (required for 3D graphics) links to libxxf86vm, and loads libGL at runtime
       # OpenGL versions newer than 3.0 cause "javax.media.opengl.GLException: Not a GL2 implementation"
       makeWrapper "$out/libexec/geogebra/geogebra" "$out/bin/geogebra" \
         --prefix LD_LIBRARY_PATH : "${
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index b71099779d0e..19893ccf8590 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxi,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   fixDarwinDylibNames,
   wayland,
   wayland-scanner,
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
     libxcursor
     libxi
     libxext
-    libXxf86vm
+    libxxf86vm
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/ha/hax11/package.nix b/pkgs/by-name/ha/hax11/package.nix
index 2c295fca2643..b3abacbe9fb4 100644
--- a/pkgs/by-name/ha/hax11/package.nix
+++ b/pkgs/by-name/ha/hax11/package.nix
@@ -3,7 +3,7 @@
   multiStdenv,
   fetchFromGitHub,
   libx11,
-  libXxf86vm,
+  libxxf86vm,
   xorgproto,
   unstableGitUpdater,
 }:
@@ -26,7 +26,7 @@ multiStdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXxf86vm
+    libxxf86vm
     xorgproto
   ];
 
diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index aec05a600f8b..882672bbc36b 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   unzip,
   jre,
-  libXxf86vm,
+  libxxf86vm,
   extraJavaOpts ? "-Djosm.restart=true -Djava.net.useSystemProxies=true",
 }:
 let
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
         # Add libXxf86vm to path because it is needed by at least Kendzi3D plugin
         makeWrapper ${jre}/bin/java $out/bin/josm \
           --add-flags "${baseJavaOpts} ${extraJavaOpts} -jar $out/share/josm/josm.jar" \
-          --prefix LD_LIBRARY_PATH ":" '${libXxf86vm}/lib' \
+          --prefix LD_LIBRARY_PATH ":" '${libxxf86vm}/lib' \
           --prefix _JAVA_AWT_WM_NONREPARENTING : 1 \
           --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
       '';
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index a64a02ddbe1a..aea9552ba359 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -17,7 +17,7 @@
   libxinerama,
   libxrandr,
   libxrender,
-  libXxf86vm,
+  libxxf86vm,
   libglvnd,
   zenity,
 }:
@@ -34,7 +34,7 @@ let
     libxinerama
     libxrandr
     libxrender
-    libXxf86vm
+    libxxf86vm
     libglvnd
   ];
 
diff --git a/pkgs/by-name/li/lightlocker/package.nix b/pkgs/by-name/li/lightlocker/package.nix
index 0d960bddb718..1f155094a21c 100644
--- a/pkgs/by-name/li/lightlocker/package.nix
+++ b/pkgs/by-name/li/lightlocker/package.nix
@@ -12,7 +12,7 @@
   dbus-glib,
   libx11,
   libxscrnsaver,
-  libXxf86vm,
+  libxxf86vm,
   libxext,
   systemd,
   pantheon,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libx11
     libxscrnsaver
     libxext
-    libXxf86vm
+    libxxf86vm
     systemd
   ];
 
diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 63b02d09d5e6..324684d1e879 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -22,7 +22,7 @@
   libxdmcp,
   libxpm,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libdecor,
   libffi,
   libglut,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxpm
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libdecor
     libffi
     libglut
diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index cb46056283d9..904557bf3060 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -11,7 +11,7 @@
   libayatana-appindicator,
   libx11,
   libxcursor,
-  libXxf86vm,
+  libxxf86vm,
   versionCheckHook,
   netbird-management,
   netbird-relay,
@@ -86,7 +86,7 @@ buildGoModule (finalAttrs: {
     libayatana-appindicator
     libx11
     libxcursor
-    libXxf86vm
+    libxxf86vm
   ];
 
   subPackages = [ component.module ];
diff --git a/pkgs/by-name/ne/nexuiz/package.nix b/pkgs/by-name/ne/nexuiz/package.nix
index 477091589e34..33a11b640692 100644
--- a/pkgs/by-name/ne/nexuiz/package.nix
+++ b/pkgs/by-name/ne/nexuiz/package.nix
@@ -18,7 +18,7 @@
   libGL,
   libxpm,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   libxxf86dga,
   alsa-lib,
   # sdl
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     libGL
     libxpm
     libxext
-    libXxf86vm
+    libxxf86vm
     libxxf86dga
     alsa-lib
     # sdl
diff --git a/pkgs/by-name/no/noriskclient-launcher/package.nix b/pkgs/by-name/no/noriskclient-launcher/package.nix
index 5cc93f94681f..9bd592d1f03e 100644
--- a/pkgs/by-name/no/noriskclient-launcher/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher/package.nix
@@ -21,7 +21,7 @@
   libxcursor,
   libxext,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   noriskclient-launcher-unwrapped,
   pipewire,
   stdenv,
@@ -58,7 +58,7 @@ symlinkJoin {
       libxcursor
       libxext
       libxrandr
-      libXxf86vm
+      libxxf86vm
 
       # narrator support
       flite
diff --git a/pkgs/by-name/oc/ocelot-desktop/package.nix b/pkgs/by-name/oc/ocelot-desktop/package.nix
index acd2b27d908e..c0e1e4e98c40 100644
--- a/pkgs/by-name/oc/ocelot-desktop/package.nix
+++ b/pkgs/by-name/oc/ocelot-desktop/package.nix
@@ -19,7 +19,7 @@
   libxcursor,
   libxext,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
 
   # runtime (path)
   xrandr,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxcursor
         libxext
         libxrandr
-        libXxf86vm
+        libxxf86vm
       ];
       runtimePrograms = lib.optionals stdenv.hostPlatform.isLinux [
         # https://github.com/LWJGL/lwjgl/issues/128
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index eb30117219fe..3cd764dfda16 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -16,7 +16,7 @@
   gtk2,
   gtk3,
   libxtst,
-  libXxf86vm,
+  libxxf86vm,
   glib,
   alsa-lib,
   ffmpeg_7,
@@ -108,7 +108,7 @@ stdenv.mkDerivation {
     gtk2
     gtk3
     libxtst
-    libXxf86vm
+    libxxf86vm
     glib
     alsa-lib
     (if atLeast21 then ffmpeg_7 else ffmpeg_7-headless)
diff --git a/pkgs/by-name/op/openxr-loader/package.nix b/pkgs/by-name/op/openxr-loader/package.nix
index fa7c82846d09..12cb9367e534 100644
--- a/pkgs/by-name/op/openxr-loader/package.nix
+++ b/pkgs/by-name/op/openxr-loader/package.nix
@@ -5,7 +5,7 @@
   cmake,
   python3,
   libx11,
-  libXxf86vm,
+  libxxf86vm,
   libxrandr,
   vulkan-headers,
   libGL,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
-    libXxf86vm
+    libxxf86vm
     libxrandr
     wayland
   ];
diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
index b16d15ee409a..9b4c5afa479f 100644
--- a/pkgs/by-name/po/polyglot/package.nix
+++ b/pkgs/by-name/po/polyglot/package.nix
@@ -7,7 +7,7 @@
   maven,
   libGL,
   xdg-utils,
-  libXxf86vm,
+  libxxf86vm,
   zip,
   zlib,
 }:
@@ -60,7 +60,7 @@ maven.buildMavenPackage rec {
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libGL
-          libXxf86vm
+          libxxf86vm
         ]
       }"
 
diff --git a/pkgs/by-name/po/portablemc/package.nix b/pkgs/by-name/po/portablemc/package.nix
index ef0f340a9756..812b6fa2f9f9 100644
--- a/pkgs/by-name/po/portablemc/package.nix
+++ b/pkgs/by-name/po/portablemc/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxcursor,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libpulseaudio,
   libGL,
   glfw,
@@ -35,7 +35,7 @@ let
     libxext
     libxcursor
     libxrandr
-    libXxf86vm
+    libxxf86vm
 
     # lwjgl
     libpulseaudio
diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 1b4d4616e68e..d443d52220e1 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libxext,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libjack2,
   libpulseaudio,
   libusb1,
@@ -93,7 +93,7 @@ symlinkJoin {
         libxcursor
         libxext
         libxrandr
-        libXxf86vm
+        libxxf86vm
 
         udev # oshi
 
diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index fb1dc45493a6..25f05d36891a 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -9,7 +9,7 @@
   libxxf86dga,
   alsa-lib,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libxext,
   SDL2,
   glibc,
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
     libxxf86dga
     alsa-lib
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libxext
     SDL2
     glibc
@@ -55,8 +55,8 @@ stdenv.mkDerivation {
     sed -i -e 's#Sys_LoadLibrary( "libasound.so.2" )#Sys_LoadLibrary( "${alsa-lib}/lib/libasound.so.2" )#' code/unix/linux_snd.c
     sed -i -e 's#Sys_LoadLibrary( "libXxf86dga.so.1" )#Sys_LoadLibrary( "${libxxf86dga}/lib/libXxf86dga.so.1" )#' code/unix/x11_dga.c
     sed -i -e 's#Sys_LoadLibrary( "libXrandr.so.2" )#Sys_LoadLibrary( "${libxrandr}/lib/libXrandr.so.2" )#' code/unix/x11_randr.c
-    sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libXxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_randr.c
-    sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libXxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_vidmode.c
+    sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libxxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_randr.c
+    sed -i -e 's#Sys_LoadLibrary( "libXxf86vm.so.1" )#Sys_LoadLibrary( "${libxxf86vm}/lib/libXxf86vm.so.1" )#' code/unix/x11_vidmode.c
     sed -i -e 's#"libcurl.so.4"#"${curl.out}/lib/libcurl.so.4"#' code/client/cl_curl.h
   '';
 
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 4aa1c071c640..6e957a924503 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -20,7 +20,7 @@
   libxext,
   libxkbcommon,
   libxml2,
-  libXxf86vm,
+  libxxf86vm,
   makeBinaryWrapper,
   mbedtls,
   libgbm,
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxdmcp
     libxext
-    libXxf86vm
+    libxxf86vm
     libdrm
     libpulseaudio
     libv4l
diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index 8b357475ebf1..a566c6e6e964 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -13,7 +13,7 @@
   libGL,
   libpulseaudio,
   libsm,
-  libXxf86vm,
+  libxxf86vm,
   libx11,
   openssl_1_1,
   pango,
@@ -49,7 +49,7 @@ let
       glibc
       gtk2-x11
       libsm
-      libXxf86vm
+      libxxf86vm
       libx11
       openssl_1_1
       pango
@@ -124,7 +124,7 @@ buildFHSEnv {
     libGL
     libpulseaudio
     libsm
-    libXxf86vm
+    libxxf86vm
     libx11
     openssl_1_1
     pango
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 08ed40d90a08..8db85914984d 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxt,
   libxrender,
-  libXxf86vm,
+  libxxf86vm,
   openscenegraph,
   expat,
   libpng12,
@@ -56,7 +56,7 @@ let
     libxi
     libxt
     libxrender
-    libXxf86vm
+    libxxf86vm
     openscenegraph
     expat
     libpng12
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxt
     libxrender
-    libXxf86vm
+    libxxf86vm
     zlib
     bash
     expat
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index f626c0a36c4b..af90b505eaae 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -27,7 +27,7 @@
   libxfixes,
   libxtst,
   nss,
-  libXxf86vm,
+  libxxf86vm,
   gtk3,
   gdk-pixbuf,
   pango,
@@ -97,7 +97,7 @@ buildFHSEnv {
     libxfixes
     libxtst
     nss
-    libXxf86vm
+    libxxf86vm
     gtk3
     gdk-pixbuf
     pango
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 3e92b98e9c9e..1388e616bf40 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -17,7 +17,7 @@
   libxinerama,
   libxrandr,
   libxrender,
-  libXxf86vm,
+  libxxf86vm,
   libglvnd,
   zenity,
 }:
@@ -35,7 +35,7 @@ let
     libxinerama
     libxrandr
     libxrender
-    libXxf86vm
+    libxxf86vm
     libglvnd
   ];
 
diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 5c7fa33bb892..37a81f2c4cfb 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -8,7 +8,7 @@
   jre,
   libGL,
   libpulseaudio,
-  libXxf86vm,
+  libxxf86vm,
   nix-update-script,
 }:
 let
@@ -32,7 +32,7 @@ let
     lib.optionals stdenv.hostPlatform.isLinux [
       libGL
       libpulseaudio
-      libXxf86vm
+      libxxf86vm
     ]
   );
 in
diff --git a/pkgs/by-name/ur/urbanterror/package.nix b/pkgs/by-name/ur/urbanterror/package.nix
index c62e29c643ba..bb74f59058c3 100644
--- a/pkgs/by-name/ur/urbanterror/package.nix
+++ b/pkgs/by-name/ur/urbanterror/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libGLU,
   openal,
-  libXxf86vm,
+  libxxf86vm,
   SDL,
   makeDesktopItem,
 }:
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     libGL
     libGLU
     openal
-    libXxf86vm
+    libxxf86vm
     SDL
   ];
 
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 0f3394989627..dc8156624e77 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxi,
   libxrandr,
-  libXxf86vm,
+  libxxf86vm,
   libxtst,
   copyDesktopItems,
   makeDesktopItem,
@@ -27,7 +27,7 @@ let
     libxcursor
     libxi
     libxrandr
-    libXxf86vm
+    libxxf86vm
     libxtst
     fontconfig
   ];
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index db4bd8eac442..96d93fe3e942 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libxinerama,
   libxtst,
-  libXxf86vm,
+  libxxf86vm,
   pkg-config,
   xorgproto,
   compat28 ? false,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxinerama
     libxtst
-    libXxf86vm
+    libxxf86vm
     xorgproto
   ]
   ++ lib.optional withCurl curl
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 8e7dd0ac1519..2dfffacec6a9 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -12,7 +12,7 @@
   libsm,
   libxinerama,
   libxtst,
-  libXxf86vm,
+  libxxf86vm,
   libnotify,
   libpng,
   libsecret,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxinerama
     libxtst
-    libXxf86vm
+    libxxf86vm
     libnotify # wxNotificationMessage backend
     libsecret # wxSecretStore backend
     libxkbcommon # proper key codes in key events
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index df831e408165..10e67f63b2c4 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -12,7 +12,7 @@
   libsm,
   libxinerama,
   libxtst,
-  libXxf86vm,
+  libxxf86vm,
   libnotify,
   libpng,
   libsecret,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxinerama
     libxtst
-    libXxf86vm
+    libxxf86vm
     libnotify # wxNotificationMessage backend
     libsecret # wxSecretStore backend
     libxkbcommon # proper key codes in key events
diff --git a/pkgs/by-name/xc/xcalib/package.nix b/pkgs/by-name/xc/xcalib/package.nix
index 2ded8453a457..37b91a7dd9e3 100644
--- a/pkgs/by-name/xc/xcalib/package.nix
+++ b/pkgs/by-name/xc/xcalib/package.nix
@@ -5,7 +5,7 @@
   cmake,
   ninja,
   libx11,
-  libXxf86vm,
+  libxxf86vm,
   libxrandr,
   samurai,
   fetchpatch,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXxf86vm
+    libxxf86vm
     libxrandr
     samurai
   ];
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index 76ebc71b86b8..3efd0356c230 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -9,7 +9,7 @@
   libxinerama,
   libxtst,
   libxv,
-  libXxf86vm,
+  libxxf86vm,
   libjpeg,
   libpng,
   lirc,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxtst
     libxv
-    libXxf86vm
+    libxxf86vm
     libjpeg
     libpng
     lirc
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 6c4e59c6b058..4e07eec84197 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -21,7 +21,7 @@
   libxi,
   libxrender,
   libxtst,
-  libXxf86vm,
+  libxxf86vm,
   util-linux,
   socat,
 }:
@@ -81,7 +81,7 @@ stdenvNoCC.mkDerivation rec {
     libxi
     libxrender
     libxtst
-    libXxf86vm
+    libxxf86vm
     util-linux
     socat
   ];
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index 1713ce0c8580..013ba64959b0 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -18,7 +18,7 @@
   libxinerama,
   libxrandr,
   libxt,
-  libXxf86vm,
+  libxxf86vm,
   libxml2,
   makeWrapper,
   pam,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxrandr
     libxt
-    libXxf86vm
+    libxxf86vm
     libxml2
     pam
     perlPackages.LWPProtocolHttps
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 8ab582164c8e..97349be2aac9 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -16,7 +16,7 @@
   libxkbcommon,
   libxrandr,
   libxscrnsaver,
-  libXxf86vm,
+  libxxf86vm,
   udev,
   vulkan-loader,
   wayland, # (not used by default, enable with SDL_VIDEODRIVER=wayland - doesn't support HiDPI)
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libxrandr
     libxscrnsaver
-    libXxf86vm
+    libxxf86vm
     udev
     vulkan-loader
     wayland
diff --git a/pkgs/by-name/ze/zesarux/package.nix b/pkgs/by-name/ze/zesarux/package.nix
index ce32d03d700d..26d3f11b30f0 100644
--- a/pkgs/by-name/ze/zesarux/package.nix
+++ b/pkgs/by-name/ze/zesarux/package.nix
@@ -6,7 +6,7 @@
   aalib,
   alsa-lib,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   libcaca,
   libpulseaudio,
   libsndfile,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     aalib
     alsa-lib
-    libXxf86vm
+    libxxf86vm
     libxext
     libcaca
     libpulseaudio
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 663bb16a55c5..33f6231aafbd 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -12,7 +12,7 @@
   withJcef ? true,
 
   libxdamage,
-  libXxf86vm,
+  libxxf86vm,
   libxrandr,
   libxi,
   libxcursor,
@@ -136,7 +136,7 @@ jdk.overrideAttrs (oldAttrs: rec {
     LIBDIRS="${
       lib.makeLibraryPath [
         libxdamage
-        libXxf86vm
+        libxxf86vm
         libxrandr
         libxi
         libxcursor
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 49b12cb3223c..fa50aef21339 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -29,7 +29,7 @@
   libxt,
   libxxf86dga,
   libxxf86misc,
-  libXxf86vm,
+  libxxf86vm,
   openal,
   physfs,
   pkg-config,
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     libxt
     libxxf86dga
     libxxf86misc
-    libXxf86vm
+    libxxf86vm
     xorgproto
   ]
   ++ lib.optionals useSDL [
diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
index cf4444d2bc47..8453364a447f 100644
--- a/pkgs/development/libraries/allegro/default.nix
+++ b/pkgs/development/libraries/allegro/default.nix
@@ -17,7 +17,7 @@
   libvorbis,
   libxxf86dga,
   libxxf86misc,
-  libXxf86vm,
+  libxxf86vm,
   openal,
   libGLU,
   libGL,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libvorbis
     libxxf86dga
     libxxf86misc
-    libXxf86vm
+    libxxf86vm
     openal
     libGLU
     libGL
diff --git a/pkgs/development/libraries/irrlicht/default.nix b/pkgs/development/libraries/irrlicht/default.nix
index 8a2e5f64b04d..b494459c245a 100644
--- a/pkgs/development/libraries/irrlicht/default.nix
+++ b/pkgs/development/libraries/irrlicht/default.nix
@@ -6,7 +6,7 @@
   libGL,
   libxrandr,
   libx11,
-  libXxf86vm,
+  libxxf86vm,
   zlib,
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     libGL
     libxrandr
     libx11
-    libXxf86vm
+    libxxf86vm
   ]
   ++ lib.optional stdenv.hostPlatform.isAarch64 zlib;
 
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index de721a756fec..00a1ef96000e 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -24,7 +24,7 @@
   libxrandr,
   libxrender,
   libxt,
-  libXxf86vm,
+  libxxf86vm,
   xorgproto,
   # optional
   withNvidiaCg ? false,
@@ -92,7 +92,7 @@ let
         libxrandr
         libxrender
         libxt
-        libXxf86vm
+        libxxf86vm
         xorgproto
       ]
       ++ lib.optionals withNvidiaCg [
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 3eb8ec17b533..e33e4e871716 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -28,7 +28,7 @@
   libsm,
   libxinerama,
   libxtst,
-  libXxf86vm,
+  libxxf86vm,
   libglvnd,
   libgbm,
   pango,
@@ -105,7 +105,7 @@ buildPythonPackage rec {
     libsm
     libxinerama
     libxtst
-    libXxf86vm
+    libxxf86vm
     libglvnd
     libgbm
     webkitgtk_4_1
diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 6f01eb32636f..a0de27407762 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -23,7 +23,7 @@
   libGL,
   libxpm,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   alsa-lib,
   # sdl
   SDL2,
@@ -107,7 +107,7 @@ let
       libGL
       libxpm
       libxext
-      libXxf86vm
+      libxxf86vm
       alsa-lib
     ]
     ++ lib.optionals withSDL [ SDL2 ];
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index cf612b17c027..e47dc3cb4e61 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -15,7 +15,7 @@ nvidia_x11: sha256:
   libxv,
   libxrandr,
   libxext,
-  libXxf86vm,
+  libxxf86vm,
   libvdpau,
   librsvg,
   libglvnd,
@@ -146,7 +146,7 @@ stdenv.mkDerivation {
     libxv
     libxrandr
     libxext
-    libXxf86vm
+    libxxf86vm
     libvdpau
     nvidia_x11
     dbus
