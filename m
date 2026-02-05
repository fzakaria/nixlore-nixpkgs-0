From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] various: rename references from libXmu to libxmu
Date: Thu, 05 Feb 2026 21:16:09 +0000
Message-ID: <487427.patch.b87857cea920@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/b87857cea920264ccf529262ed97d9a535608450
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/office/softmaker/generic.nix              | 4 ++--
 pkgs/applications/science/astronomy/celestia/default.nix    | 4 ++--
 pkgs/applications/science/math/R/default.nix                | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/mythtv/default.nix                  | 6 +++---
 pkgs/applications/virtualization/virtualbox/default.nix     | 4 ++--
 .../virtualization/virtualbox/guest-additions/builder.nix   | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/by-name/ba/baudline/package.nix                        | 4 ++--
 pkgs/by-name/bo/boinc/package.nix                           | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ch/chipmunk/package.nix                        | 4 ++--
 pkgs/by-name/de/desmume/package.nix                         | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/fb/fbpanel/package.nix                         | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/freecad/package.nix                         | 4 ++--
 pkgs/by-name/fr/freenect/package.nix                        | 4 ++--
 pkgs/by-name/ge/geant4/package.nix                          | 4 ++--
 pkgs/by-name/ge/genymotion/package.nix                      | 4 ++--
 pkgs/by-name/gl/gle/package.nix                             | 4 ++--
 pkgs/by-name/gl/glew/package.nix                            | 4 ++--
 pkgs/by-name/gl/glew_1_10/package.nix                       | 4 ++--
 pkgs/by-name/gl/glui/package.nix                            | 4 ++--
 pkgs/by-name/gn/gnustep-back/package.nix                    | 4 ++--
 pkgs/by-name/gr/groff/package.nix                           | 4 ++--
 pkgs/by-name/gw/gwyddion/package.nix                        | 2 +-
 pkgs/by-name/hu/hugin/package.nix                           | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                           | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                         | 4 ++--
 pkgs/by-name/ka/katawa-shoujo/package.nix                   | 4 ++--
 pkgs/by-name/la/larswm/package.nix                          | 4 ++--
 pkgs/by-name/lx/lxpanel/package.nix                         | 4 ++--
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/op/opencascade-occt/package.nix                | 4 ++--
 pkgs/by-name/op/opencsg/package.nix                         | 4 ++--
 pkgs/by-name/pl/plib/package.nix                            | 4 ++--
 pkgs/by-name/si/sil/package.nix                             | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sn/sndpeek/package.nix                         | 4 ++--
 pkgs/by-name/so/soxt/package.nix                            | 4 ++--
 pkgs/by-name/st/stardust/package.nix                        | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wa/wallutils/package.nix                       | 4 ++--
 pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix       | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix                     | 4 ++--
 pkgs/by-name/wm/wmctrl/package.nix                          | 4 ++--
 pkgs/by-name/x3/x3270/package.nix                           | 4 ++--
 pkgs/by-name/xa/Xaw3d/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xc/xclip/package.nix                           | 4 ++--
 pkgs/by-name/xc/xconq/package.nix                           | 4 ++--
 pkgs/by-name/xe/xedit/package.nix                           | 4 ++--
 pkgs/by-name/xf/xfce4-taskmanager/package.nix               | 4 ++--
 pkgs/by-name/xf/xfig/package.nix                            | 4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix                     | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/by-name/zu/zutty/package.nix                           | 4 ++--
 pkgs/development/compilers/gcl/default.nix                  | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 61 files changed, 122 insertions(+), 122 deletions(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index e0816aa5e4c6..952af13f1c68 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -23,7 +23,7 @@
   libXt,
   libxaw,
   libxau,
-  libXmu,
+  libxmu,
   libsodium,
   libice,
   wayland-scanner,
@@ -185,7 +185,7 @@ stdenv.mkDerivation {
     libXt
     libxaw
     libxau
-    libXmu
+    libxmu
   ]
   ++ lib.optional (guiSupport == "gtk2") gtk2-x11
   ++ lib.optional (guiSupport == "gtk3") gtk3-x11
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index ba2e7f4a5eef..b9b02b685eab 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -13,7 +13,7 @@
   libGL,
   libx11,
   libxext,
-  libXmu,
+  libxmu,
   libXrandr,
   libXrender,
 
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libGL
     libx11
     libxext
-    libXmu
+    libxmu
     libXrandr
     libXrender
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/applications/science/astronomy/celestia/default.nix b/pkgs/applications/science/astronomy/celestia/default.nix
index 67942ed248ad..d7215163a78b 100644
--- a/pkgs/applications/science/astronomy/celestia/default.nix
+++ b/pkgs/applications/science/astronomy/celestia/default.nix
@@ -9,7 +9,7 @@
   gtkglext,
   libjpeg_turbo,
   libtheora,
-  libXmu,
+  libxmu,
   lua,
   libGLU,
   libGL,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     perl
     libjpeg_turbo
     libtheora
-    libXmu
+    libxmu
     libGLU
     libGL
   ];
diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 2bb4d916ebed..24ee6f0449f1 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -5,7 +5,7 @@
   bzip2,
   gfortran,
   libx11,
-  libXmu,
+  libxmu,
   libXt,
   libjpeg,
   libpng,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     gfortran
     libx11
-    libXmu
+    libxmu
     libXt
     libXt
     libjpeg
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 57639826487d..5c1272bc61ab 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -95,7 +95,7 @@
   libx11,
   xorgproto,
   libXt,
-  libXmu,
+  libxmu,
   libxext,
   libxinerama,
   libXrandr,
@@ -353,7 +353,7 @@ stdenv.mkDerivation (
       libx11
       xorgproto
       libXt
-      libXmu
+      libxmu
       libxext.dev
       libxdmcp
       libxinerama
diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index 06984df7a575..ab09b22e09c6 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -25,7 +25,7 @@
   libXvMC,
   libxinerama,
   libXxf86vm,
-  libXmu,
+  libxmu,
   yasm,
   libuuid,
   taglib,
@@ -79,10 +79,10 @@ stdenv.mkDerivation rec {
     libXv
     libXrandr
     libXvMC
-    libXmu
+    libxmu
     libxinerama
     libXxf86vm
-    libXmu
+    libxmu
     libuuid
     taglib
     exiv2
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 0143a199ee31..e4dd7f15a574 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -15,7 +15,7 @@
   libxext,
   libxcursor,
   libxfixes,
-  libXmu,
+  libxmu,
   SDL2,
   libcap,
   libGL,
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     pam
     makeself
     perl
-    libXmu
+    libxmu
     libXrandr
     libpng
     libopus
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index 5a212867b23f..54cd5c0c4925 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -7,7 +7,7 @@
   libxslt,
   libxext,
   libxcursor,
-  libXmu,
+  libxmu,
   glib,
   libXrandr,
   dbus,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxcursor
     pam
-    libXmu
+    libxmu
     libXrandr
   ];
 
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index 1a40ebcf36fb..c56d2e780e59 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -14,7 +14,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXmu,
+  libxmu,
   libXpm,
   libjpeg,
   libpng,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libxext
     libxft
     libxinerama
-    libXmu
+    libxmu
     libXpm
     libjpeg
     libpng
diff --git a/pkgs/by-name/ba/baudline/package.nix b/pkgs/by-name/ba/baudline/package.nix
index 6afbb33538a8..135586f86ac5 100644
--- a/pkgs/by-name/ba/baudline/package.nix
+++ b/pkgs/by-name/ba/baudline/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  libXmu,
+  libxmu,
   libXt,
   libx11,
   libxext,
@@ -13,7 +13,7 @@
 
 let
   rpath = lib.makeLibraryPath [
-    libXmu
+    libxmu
     libXt
     libx11
     libxext
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
index 659d91c3bddd..34c1c29deab7 100644
--- a/pkgs/by-name/bo/boinc/package.nix
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -9,7 +9,7 @@
   curl,
   libGLU,
   libGL,
-  libXmu,
+  libxmu,
   libxi,
   libglut,
   libjpeg,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (!headless) [
     libGLU
     libGL
-    libXmu
+    libxmu
     libxi
     libglut
     libjpeg
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index e8ffa5091629..883a1d2aaf6b 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -14,7 +14,7 @@
   libxft,
   xbitmaps,
   libjpeg,
-  libXmu,
+  libxmu,
   libxdmcp,
   libXScrnSaver,
   bdftopcf,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     xbitmaps
     libjpeg
-    libXmu
+    libxmu
     libxdmcp
     libXScrnSaver
     tcl
diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix
index cd0c388155f3..a0803dee80c7 100644
--- a/pkgs/by-name/ch/chipmunk/package.nix
+++ b/pkgs/by-name/ch/chipmunk/package.nix
@@ -11,7 +11,7 @@
   libx11,
   xorgproto,
   libxi,
-  libXmu,
+  libxmu,
   fetchpatch,
   libXrandr,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libxi
-    libXmu
+    libxmu
     libXrandr
   ];
 
diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index 94064d3b704c..cc6b654542e4 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   intltool,
   libGLU,
-  libXmu,
+  libxmu,
   libpcap,
   libtool,
   lua,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     gtk3
     libGLU
-    libXmu
+    libxmu
     libpcap
     openal
     soundtouch
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index f281a820726b..aa68d7d1d44a 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -11,7 +11,7 @@
   freetype,
   sfml_2,
   libxi,
-  libXmu,
+  libxmu,
   libxext,
   libXt,
   libsm,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     sfml_2
     libxi
-    libXmu
+    libxmu
     libxext
     libXt
     libsm
diff --git a/pkgs/by-name/fb/fbpanel/package.nix b/pkgs/by-name/fb/fbpanel/package.nix
index 61851c729b10..d9bd66066453 100644
--- a/pkgs/by-name/fb/fbpanel/package.nix
+++ b/pkgs/by-name/fb/fbpanel/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXmu,
+  libxmu,
   libXpm,
   gtk2,
   libpng,
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     libx11
-    libXmu
+    libxmu
     libXpm
     gtk2
     libpng
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index f6e803b3b1e3..1aa5bc8d8f88 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -17,7 +17,7 @@
   xorgproto,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
   libXt,
   simgear,
   zlib,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libxext
     libxi
-    libXmu
+    libxmu
     libXt
     (simgear.override { openscenegraph = openscenegraph; })
     zlib
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index c98d0a4cd32d..9bee57d7e7fd 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libredwg,
   libspnav,
-  libXmu,
+  libxmu,
   medfile,
   ninja,
   ode,
@@ -81,7 +81,7 @@ freecad-utils.makeCustomizable (
       gts
       hdf5
       libGLU
-      libXmu
+      libxmu
       libspnav
       medfile
       ode
diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index c72af1226664..96de60571fe8 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -9,7 +9,7 @@
   libGLU,
   libGL,
   libxi,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libxi
-    libXmu
+    libxmu
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index acec7a602a47..457dbd6f5d67 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -13,7 +13,7 @@
   libGLX,
   libx11,
   libxext,
-  libXmu,
+  libxmu,
   libXpm,
   motif,
   python3,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals enableOpenGLX11 [
       libGLU
       libxext
-      libXmu
+      libxmu
     ]
     ++ lib.optionals enableInventor [
       libXpm
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 2b012a017140..53247915b792 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -20,7 +20,7 @@
   gtk3,
   pixman,
   # For glewinfo
-  libXmu,
+  libxmu,
   libxi,
   libxext,
 }:
@@ -32,7 +32,7 @@ let
     glib
     libx11
     libxkbcommon
-    libXmu
+    libxmu
     libxi
     libxext
     libGL
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index 5994eaa1fa4a..589ea26a04b2 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -6,7 +6,7 @@
   libglut,
   libx11,
   libXt,
-  libXmu,
+  libxmu,
   libxi,
   libxext,
   libGL,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libglut
     libx11
     libXt
-    libXmu
+    libxmu
     libxi
     libxext
   ];
diff --git a/pkgs/by-name/gl/glew/package.nix b/pkgs/by-name/gl/glew/package.nix
index 834b6f739755..bc9265b05632 100644
--- a/pkgs/by-name/gl/glew/package.nix
+++ b/pkgs/by-name/gl/glew/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   libGLU,
-  libXmu,
+  libxmu,
   libxi,
   libxext,
   enableEGL ? (!stdenv.hostPlatform.isDarwin),
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libXmu
+    libxmu
     libxi
     libxext
   ];
diff --git a/pkgs/by-name/gl/glew_1_10/package.nix b/pkgs/by-name/gl/glew_1_10/package.nix
index 5f768ef4c161..5160b95ef95d 100644
--- a/pkgs/by-name/gl/glew_1_10/package.nix
+++ b/pkgs/by-name/gl/glew_1_10/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libGLU,
-  libXmu,
+  libxmu,
   libxi,
   libxext,
   testers,
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libXmu
+    libxmu
     libxi
     libxext
   ];
diff --git a/pkgs/by-name/gl/glui/package.nix b/pkgs/by-name/gl/glui/package.nix
index d9aa93257dda..d3569d97177d 100644
--- a/pkgs/by-name/gl/glui/package.nix
+++ b/pkgs/by-name/gl/glui/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglut
     libGLU
     libGL
-    libXmu
+    libxmu
     libxext
     libx11
     libxi
diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index f79f3a40beab..0682ff350431 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -7,7 +7,7 @@
   freetype,
   gnustep-gui,
   libxft,
-  libXmu,
+  libxmu,
   pkg-config,
   wrapGNUstepAppsHook,
 }:
@@ -31,7 +31,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libxft
-    libXmu
+    libxmu
   ];
 
   propagatedBuildInputs = [ gnustep-gui ];
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index bb0161c27140..d3eb3f74a956 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxaw,
   libXt,
-  libXmu, # for postscript and html output
+  libxmu, # for postscript and html output
   enableHtml ? false,
   psutils,
   netpbm, # for html output
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libx11
     libxaw
     libXt
-    libXmu
+    libxmu
   ]
   ++ lib.optionals enableHtml [
     psutils
diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index e237516fda1b..367303383de2 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -15,7 +15,7 @@
   libxml2,
   libwebpSupport ? true,
   libwebp,
-  # libXmu is not used if libunique is.
+  # libxmu is not used if libunique is.
   libXmuSupport ? false,
   libxmu,
   libxsltSupport ? true,
diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index d2470c3da3c3..053b9c7f8f83 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -21,7 +21,7 @@
   libtiff,
   libx11,
   libxi,
-  libXmu,
+  libxmu,
   libGLU,
   libGL,
   openexr,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     libx11
     libxi
-    libXmu
+    libxmu
     libGLU
     libGL
     openexr
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index f4d4e0a9d2fa..b319368f0247 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchzip,
   libglut,
-  libXmu,
+  libxmu,
   libxi,
   libx11,
   libice,
@@ -21,7 +21,7 @@
 }:
 let
   lpath = lib.makeLibraryPath [
-    libXmu
+    libxmu
     libxi
     libx11
     libglut
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index 8f75082f28ee..1f229bb18bdc 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
   libXt,
   libXtst,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxi
-    libXmu
+    libxmu
     libXt
     libXtst
   ];
diff --git a/pkgs/by-name/ka/katawa-shoujo/package.nix b/pkgs/by-name/ka/katawa-shoujo/package.nix
index f669d589d874..f89a73117923 100644
--- a/pkgs/by-name/ka/katawa-shoujo/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo/package.nix
@@ -18,7 +18,7 @@
   libx11,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
   runtimeShell,
   SDL_compat,
   SDL_image,
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    libXmu
+    libxmu
     libGL
     libGLU
   ];
diff --git a/pkgs/by-name/la/larswm/package.nix b/pkgs/by-name/la/larswm/package.nix
index d0bcf3108027..73948297e8f5 100644
--- a/pkgs/by-name/la/larswm/package.nix
+++ b/pkgs/by-name/la/larswm/package.nix
@@ -6,7 +6,7 @@
   gccmakedep,
   libx11,
   libxext,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXmu
+    libxmu
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/lx/lxpanel/package.nix b/pkgs/by-name/lx/lxpanel/package.nix
index bfef5de207ad..31f378651304 100644
--- a/pkgs/by-name/lx/lxpanel/package.nix
+++ b/pkgs/by-name/lx/lxpanel/package.nix
@@ -16,7 +16,7 @@
   libfm,
   libwnck,
   libwnck2,
-  libXmu,
+  libxmu,
   libXpm,
   cairo,
   gdk-pixbuf,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     (libfm.override { inherit withGtk3; })
     (if withGtk3 then libwnck else libwnck2)
-    libXmu
+    libxmu
     libXpm
     cairo
     gdk-pixbuf
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 830a6f516257..8678565d3f81 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxft,
   libXrender,
-  libXmu,
+  libxmu,
   libXt,
   expat,
   libjpeg,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libxext
     libxft
     libXrender
-    libXmu
+    libxmu
     libXt
     expat
     libjpeg
diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 1b7a098ece01..f401d2cb07f9 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libGLU,
   libxext,
-  libXmu,
+  libxmu,
   libxi,
   vtk,
   withVtk ? false,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libGL
     libGLU
     libxext
-    libXmu
+    libxmu
     libxi
     rapidjson
   ]
diff --git a/pkgs/by-name/op/opencsg/package.nix b/pkgs/by-name/op/opencsg/package.nix
index 9fa36ea0f24c..134d6af97caf 100644
--- a/pkgs/by-name/op/opencsg/package.nix
+++ b/pkgs/by-name/op/opencsg/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libglut,
   glew,
-  libXmu,
+  libxmu,
   libxext,
   libx11,
   fixDarwinDylibNames,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libglut
-    libXmu
+    libxmu
     libxext
     libx11
   ];
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index fbfd475afcb9..96dd966d2f13 100644
--- a/pkgs/by-name/pl/plib/package.nix
+++ b/pkgs/by-name/pl/plib/package.nix
@@ -9,7 +9,7 @@
   SDL,
   libxi,
   libsm,
-  libXmu,
+  libxmu,
   libxext,
   libx11,
 }:
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     # The following libs ought to be propagated build inputs of Mesa.
     libxi
     libsm
-    libXmu
+    libxmu
     libxext
     libx11
   ];
diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index ac8ddd7fa29c..52d1738f753b 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -8,7 +8,7 @@
   libxaw,
   libXt,
   libxext,
-  libXmu,
+  libxmu,
   makeWrapper,
   writeScript,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxaw
     libXt
     libxext
-    libXmu
+    libxmu
   ];
 
   sourceRoot = "${finalAttrs.src.name}/Sil/src";
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index b3d067cff1ff..4c1f11005087 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -11,7 +11,7 @@
   libice,
   libsm,
   libXt,
-  libXmu,
+  libxmu,
   libGLU,
   libGL,
   boost179,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libXt
-    libXmu
+    libxmu
     libGLU
     libGL
     boost179
diff --git a/pkgs/by-name/sn/sndpeek/package.nix b/pkgs/by-name/sn/sndpeek/package.nix
index 7506bf3e5763..ae6082b93820 100644
--- a/pkgs/by-name/sn/sndpeek/package.nix
+++ b/pkgs/by-name/sn/sndpeek/package.nix
@@ -8,7 +8,7 @@
   libgbm,
   libGLU,
   libx11,
-  libXmu,
+  libxmu,
   libxext,
   libxi,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libsndfile
     libx11
-    libXmu
+    libxmu
     libxext
     libxi
   ];
diff --git a/pkgs/by-name/so/soxt/package.nix b/pkgs/by-name/so/soxt/package.nix
index cced4ffa5c4c..65d201b010e3 100644
--- a/pkgs/by-name/so/soxt/package.nix
+++ b/pkgs/by-name/so/soxt/package.nix
@@ -6,7 +6,7 @@
   coin3d,
   motif,
   libxext,
-  libXmu,
+  libxmu,
   libGLU,
   libGL,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libxext
-    libXmu
+    libxmu
   ];
 
   meta = {
diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index bdd705804248..2066ae3f68e2 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -8,7 +8,7 @@
   SDL_compat,
   libx11,
   libxi,
-  libXmu,
+  libxmu,
   libxext,
   libGLU,
   libGL,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL_compat
     libx11
     libxi
-    libXmu
+    libxmu
     libxext
     libGLU
     libGL
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index f709f9536a2f..ac0946e86963 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -7,7 +7,7 @@
   imake,
   gccmakedep,
   libXt,
-  libXmu,
+  libxmu,
   libxaw,
   libxext,
   libsm,
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     libx11
     xorgproto
     libXt
-    libXmu
+    libxmu
     libxaw
     libxext
     libsm
diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index 7a55bd4e55df..54a28cf554f0 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxcursor,
-  libXmu,
+  libxmu,
   libXpm,
   libheif,
   pkg-config,
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [
     libx11
     libxcursor
-    libXmu
+    libxmu
     libXpm
     libheif
     wayland
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
index bfe3933a76fe..85620f31dcde 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
@@ -5,7 +5,7 @@
   libx11,
   libxext,
   libxfixes,
-  libXmu,
+  libxmu,
   libXpm,
   pkg-config,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxfixes
-    libXmu
+    libxmu
     libXpm
   ];
 
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 664f4c7f17f1..47b55f6bed8a 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXmu,
+  libxmu,
   libXpm,
   libXrandr,
   libXres,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libxinerama
-    libXmu
+    libxmu
     libXpm
     libXrandr
     libXres
diff --git a/pkgs/by-name/wm/wmctrl/package.nix b/pkgs/by-name/wm/wmctrl/package.nix
index 01b2fc18aeb0..ae236690dc61 100644
--- a/pkgs/by-name/wm/wmctrl/package.nix
+++ b/pkgs/by-name/wm/wmctrl/package.nix
@@ -5,7 +5,7 @@
   libx11,
   glib,
   pkg-config,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ glib.dev ];
   buildInputs = [
     libx11
-    libXmu
+    libxmu
     glib
   ];
 
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index ebdc23addc39..c74f2fa6eb50 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXt,
   libxaw,
-  libXmu,
+  libxmu,
   bdftopcf,
   mkfontdir,
   font-adobe-100dpi,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXt
     libxaw
-    libXmu
+    libxmu
     bdftopcf
     mkfontdir
     font-adobe-100dpi
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index 90d671477ecf..3bdd7728e343 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -6,7 +6,7 @@
   flex,
   pkg-config,
   libxext,
-  libXmu,
+  libxmu,
   libXpm,
   libXp,
   libXt,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXp
   ];
   propagatedBuildInputs = [
-    libXmu
+    libxmu
     libXt
     xorgproto
   ];
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 2b7a235c6efa..cb9ad07fdc83 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -9,7 +9,7 @@
   libxaw,
   libsm,
   libice,
-  libXmu,
+  libxmu,
   libxext,
   gnuchess,
   texinfo,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxaw
     libsm
     libice
-    libXmu
+    libxmu
     libxext
     gnuchess
     texinfo
diff --git a/pkgs/by-name/xc/xclip/package.nix b/pkgs/by-name/xc/xclip/package.nix
index 9ee63bd97221..058e28e314b6 100644
--- a/pkgs/by-name/xc/xclip/package.nix
+++ b/pkgs/by-name/xc/xclip/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ libXmu ];
+  buildInputs = [ libxmu ];
 
   meta = {
     description = "Tool to access the X clipboard from a console application";
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index f45fe62ca60c..a6c642dbf0eb 100644
--- a/pkgs/by-name/xc/xconq/package.nix
+++ b/pkgs/by-name/xc/xconq/package.nix
@@ -5,7 +5,7 @@
   cpio,
   xorgproto,
   libx11,
-  libXmu,
+  libxmu,
   libxaw,
   libXt,
   tcl,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     cpio
     xorgproto
     libx11
-    libXmu
+    libxmu
     libxaw
     libXt
     tcl
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 8a5fb5fa7d71..500a394ba775 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -7,7 +7,7 @@
   util-macros,
   libx11,
   libxaw,
-  libXmu,
+  libxmu,
   libXt,
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxaw
-    libXmu
+    libxmu
     libXt
   ];
 
diff --git a/pkgs/by-name/xf/xfce4-taskmanager/package.nix b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
index 651dd872a4ef..01eccbfb52b8 100644
--- a/pkgs/by-name/xf/xfce4-taskmanager/package.nix
+++ b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
@@ -14,7 +14,7 @@
   xfconf,
   libwnck,
   libx11,
-  libXmu,
+  libxmu,
   gitUpdater,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     xfconf
     libwnck
     libx11
-    libXmu
+    libxmu
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "xfce4-taskmanager-"; };
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index eee5f458b65a..503870b2ee45 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   imagemagick,
   libXpm,
-  libXmu,
+  libxmu,
   libxi,
   libXp,
   Xaw3d,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libXpm
-    libXmu
+    libxmu
     libxi
     libXp
     Xaw3d
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index eeb00bc178b6..58f846bb2125 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcomposite,
   libxft,
-  libXmu,
+  libxmu,
   libXrandr,
   libxext,
   libXScrnSaver,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxft
-    libXmu
+    libxmu
     libXrandr
     libxext
     libXScrnSaver
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index b28bffe4969f..dea95d096862 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -18,7 +18,7 @@
   libxext,
   libxfixes,
   libxfont_2,
-  libXmu,
+  libxmu,
   libXpm,
   libXrender,
   libXres,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxfont_2
-    libXmu
+    libxmu
     libXpm
     libXrender
     libXres
diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
index 4c493483df57..06f975b68420 100644
--- a/pkgs/by-name/zu/zutty/package.nix
+++ b/pkgs/by-name/zu/zutty/package.nix
@@ -6,7 +6,7 @@
   freetype,
   wafHook,
   python3,
-  libXmu,
+  libxmu,
   glew,
   ucs-fonts,
   nixosTests,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     freetype
-    libXmu
+    libxmu
     glew
   ];
 
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 46e36ce591e5..5b9db65dfb72 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -16,7 +16,7 @@
   libxext,
   libXt,
   libxaw,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libxext
     libXt
     libxaw
-    libXmu
+    libxmu
     zlib
     which
     texinfo
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 55e3059a86dc..7c147f37e14c 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -20,7 +20,7 @@
   libsm,
   libx11,
   libxaw,
-  libXmu,
+  libxmu,
   libXrandr,
   libXrender,
   libXt,
@@ -88,7 +88,7 @@ let
         libsm
         libx11
         libxaw
-        libXmu
+        libxmu
         libXrandr
         libXrender
         libXt
