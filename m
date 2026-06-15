From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/lucasew: disown some packages
Date: Mon, 15 Jun 2026 15:50:55 +0000
Message-ID: <532000.patch.45dd3c1f7a73@nixpkgs.nixlore.dev>
In-Reply-To: <532000@nixpkgs.nixlore.dev>
References: <532000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532000/commits/45dd3c1f7a73b021cd31cc9a9553e91c0e9eff8f
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 nixos/tests/xrdp-with-audio-pulseaudio.nix                    | 4 ++--
 .../networking/instant-messengers/pidgin/default.nix          | 2 +-
 pkgs/by-name/ba/backgroundremover/package.nix                 | 2 +-
 pkgs/by-name/br/bruno-cli/package.nix                         | 1 -
 pkgs/by-name/br/bruno/package.nix                             | 1 -
 pkgs/by-name/ch/chatd/package.nix                             | 2 +-
 pkgs/by-name/en/enroot/package.nix                            | 2 +-
 pkgs/by-name/fl/flet-client-flutter/package.nix               | 1 -
 pkgs/by-name/ga/gallery-dl/package.nix                        | 1 -
 pkgs/by-name/np/npm-lockfile-fix/package.nix                  | 1 -
 pkgs/by-name/pi/piped/package.nix                             | 2 +-
 pkgs/by-name/pm/pmbootstrap/package.nix                       | 1 -
 pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix            | 2 +-
 pkgs/by-name/ra/ranger/package.nix                            | 1 -
 pkgs/by-name/sh/shadershark/package.nix                       | 2 +-
 pkgs/by-name/un/unarc/package.nix                             | 2 +-
 pkgs/by-name/xp/xpra-html5/package.nix                        | 4 +---
 pkgs/by-name/xp/xpra/package.nix                              | 1 -
 pkgs/by-name/xr/xrdp/package.nix                              | 1 -
 pkgs/development/python-modules/anyqt/default.nix             | 2 +-
 pkgs/development/python-modules/baycomp/default.nix           | 2 +-
 pkgs/development/python-modules/bbox/default.nix              | 2 +-
 pkgs/development/python-modules/facenet-pytorch/default.nix   | 2 +-
 pkgs/development/python-modules/flet-cli/default.nix          | 1 -
 pkgs/development/python-modules/flet-desktop/default.nix      | 1 -
 pkgs/development/python-modules/flet-web/default.nix          | 1 -
 pkgs/development/python-modules/flet/default.nix              | 1 -
 pkgs/development/python-modules/hsh/default.nix               | 2 +-
 pkgs/development/python-modules/minexr/default.nix            | 2 +-
 pkgs/development/python-modules/mouseinfo/default.nix         | 2 +-
 pkgs/development/python-modules/naked/default.nix             | 2 +-
 pkgs/development/python-modules/opentsne/default.nix          | 2 +-
 pkgs/development/python-modules/pyautogui/default.nix         | 2 +-
 pkgs/development/python-modules/pygetwindow/default.nix       | 2 +-
 pkgs/development/python-modules/pyquaternion/default.nix      | 2 +-
 pkgs/development/python-modules/pyrect/default.nix            | 2 +-
 pkgs/development/python-modules/pyscreeze/default.nix         | 2 +-
 pkgs/development/python-modules/pytweening/default.nix        | 2 +-
 pkgs/development/python-modules/qasync/default.nix            | 2 +-
 pkgs/development/python-modules/rtfunicode/default.nix        | 2 +-
 pkgs/development/python-modules/serverfiles/default.nix       | 2 +-
 pkgs/development/python-modules/trubar/default.nix            | 2 +-
 pkgs/development/python-modules/yacs/default.nix              | 2 +-
 43 files changed, 31 insertions(+), 46 deletions(-)

diff --git a/nixos/tests/xrdp-with-audio-pulseaudio.nix b/nixos/tests/xrdp-with-audio-pulseaudio.nix
index cc630143b990..0023e6307031 100644
--- a/nixos/tests/xrdp-with-audio-pulseaudio.nix
+++ b/nixos/tests/xrdp-with-audio-pulseaudio.nix
@@ -10,8 +10,8 @@
   # - Open a browser or something that plays sound. Ex: chromium
 
   name = "xrdp-with-audio-pulseaudio";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ lucasew ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes = {
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index cff21dd33d16..b30c26877e9e 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -175,7 +175,7 @@ let
       homepage = "https://pidgin.im/";
       license = lib.licenses.gpl2Plus;
       platforms = lib.platforms.unix;
-      maintainers = [ lib.maintainers.lucasew ];
+      maintainers = [ ];
     };
   };
 
diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index 6b59dea21ab1..b46784154509 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -107,7 +107,7 @@ let
       homepage = "https://BackgroundRemoverAI.com";
       downloadPage = "https://github.com/nadermx/backgroundremover/releases";
       license = lib.licenses.mit;
-      maintainers = [ lib.maintainers.lucasew ];
+      maintainers = [ ];
     };
   };
 in
diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index 8f9c54f3e414..3feb18f23ddf 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -119,7 +119,6 @@ buildNpmPackage {
     maintainers = with lib.maintainers; [
       gepbird
       kashw2
-      lucasew
       mattpolzin
       water-sucks
     ];
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index ba007dc0a2c2..14f7d8b96727 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -196,7 +196,6 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [
       gepbird
       kashw2
-      lucasew
       mattpolzin
       redyf
       water-sucks
diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
index 5a7a52e44a68..0aac9451c4d4 100644
--- a/pkgs/by-name/ch/chatd/package.nix
+++ b/pkgs/by-name/ch/chatd/package.nix
@@ -90,7 +90,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/BruceMacD/chatd";
     changelog = "https://github.com/BruceMacD/chatd/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
     mainProgram = "chatd";
     platforms = electron.meta.platforms;
   };
diff --git a/pkgs/by-name/en/enroot/package.nix b/pkgs/by-name/en/enroot/package.nix
index 0cf1e5027bb2..7bff08c621fd 100644
--- a/pkgs/by-name/en/enroot/package.nix
+++ b/pkgs/by-name/en/enroot/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/enroot";
     changelog = "https://github.com/NVIDIA/enroot/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
     mainProgram = "enroot";
   };
 })
diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 7d85c1fc14ea..867b9d0f2e9c 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -92,7 +92,6 @@ flutter338.buildFlutterApplication rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
-      lucasew
     ];
     mainProgram = "flet";
   };
diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index a7e3de1ed9e4..dc49a388b40a 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -55,7 +55,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       dawidsowa
       FlameFlag
-      lucasew
     ];
   };
 })
diff --git a/pkgs/by-name/np/npm-lockfile-fix/package.nix b/pkgs/by-name/np/npm-lockfile-fix/package.nix
index d5ca66514895..e0a3b430e1b6 100644
--- a/pkgs/by-name/np/npm-lockfile-fix/package.nix
+++ b/pkgs/by-name/np/npm-lockfile-fix/package.nix
@@ -35,7 +35,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     mainProgram = "npm-lockfile-fix";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      lucasew
       felschr
     ];
   };
diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index e336b6ba7ef4..aab4f2408d10 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -47,7 +47,7 @@ buildNpmPackage rec {
   meta = {
     homepage = "https://github.com/TeamPiped/Piped";
     description = "Efficient and privacy-friendly YouTube frontend";
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
     license = [ lib.licenses.agpl3Plus ];
   };
 
diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 127e66e01a8c..6563b0c44e9a 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -81,7 +81,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       onny
-      lucasew
       ungeskriptet
     ];
     mainProgram = "pmbootstrap";
diff --git a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
index 532dbb392eb4..2d8f61780942 100644
--- a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     description = "xrdp sink/source pulseaudio modules";
     homepage = "https://github.com/neutrinolabs/pulseaudio-module-xrdp";
     license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 58f55f30a3a9..3cbd8343854b 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -93,7 +93,6 @@ python3Packages.buildPythonApplication {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       toonn
-      lucasew
     ];
     mainProgram = "ranger";
   };
diff --git a/pkgs/by-name/sh/shadershark/package.nix b/pkgs/by-name/sh/shadershark/package.nix
index 617099efd266..80888fac95c3 100644
--- a/pkgs/by-name/sh/shadershark/package.nix
+++ b/pkgs/by-name/sh/shadershark/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "OpenGL/X11 application for GNU/Linux consisting of a single window that shows simple 3D scene of a textured rectangle with applied vertex and fragment shaders (GLSL)";
     homepage = "https://graphics.globalcode.info/v_0/shader-shark.xhtml";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/un/unarc/package.nix b/pkgs/by-name/un/unarc/package.nix
index 5b1829ab5cae..cb3bbab57aa9 100644
--- a/pkgs/by-name/un/unarc/package.nix
+++ b/pkgs/by-name/un/unarc/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     description = "Unpacker for ArC (FreeArc) archives ('ArC\\1' header)";
     homepage = "https://github.com/xredor/unarc";
     license = lib.licenses.unfree; # unknown
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
     mainProgram = "unarc";
   };
 }
diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index 72a7d8397ea8..0d74efbfeabd 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -37,8 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Xpra-org/xpra-html5/releases/tag/v${finalAttrs.version}";
     platforms = lib.platforms.linux;
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      lucasew
-    ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index a4de10b06d8f..6d9c26e42de9 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -304,7 +304,6 @@ effectiveBuildPythonApplication rec {
     maintainers = with lib.maintainers; [
       numinit
       mvnetbiz
-      lucasew
     ];
   };
 }
diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index 922867b7a7a4..ff484fd150ce 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -214,7 +214,6 @@ let
       license = lib.licenses.asl20;
       maintainers = with lib.maintainers; [
         chvp
-        lucasew
       ];
       platforms = lib.platforms.linux;
     };
diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index 36eb77416ae1..a5bde7eecedd 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/ales-erjavec/anyqt";
     changelog = "https://github.com/ales-erjavec/anyqt/releases/tag/${finalAttrs.version}";
     license = [ lib.licenses.gpl3Only ];
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/baycomp/default.nix b/pkgs/development/python-modules/baycomp/default.nix
index 34a7a81333e8..af6474de2e17 100644
--- a/pkgs/development/python-modules/baycomp/default.nix
+++ b/pkgs/development/python-modules/baycomp/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     description = "Library for Bayesian comparison of classifiers";
     homepage = "https://github.com/janezd/baycomp";
     license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index aabb088dbeeb..771a21fa2a44 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage {
     description = "Python library for 2D/3D bounding boxes";
     homepage = "https://github.com/varunagrawal/bbox";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/facenet-pytorch/default.nix b/pkgs/development/python-modules/facenet-pytorch/default.nix
index bfd0ba85a2eb..9e8a0b21df1e 100644
--- a/pkgs/development/python-modules/facenet-pytorch/default.nix
+++ b/pkgs/development/python-modules/facenet-pytorch/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Pretrained Pytorch face detection (MTCNN) and facial recognition (InceptionResnet) models";
     homepage = "https://github.com/timesler/facenet-pytorch";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flet-cli/default.nix b/pkgs/development/python-modules/flet-cli/default.nix
index 577383f7b2db..e3665998a44a 100644
--- a/pkgs/development/python-modules/flet-cli/default.nix
+++ b/pkgs/development/python-modules/flet-cli/default.nix
@@ -59,7 +59,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
-      lucasew
     ];
     mainProgram = "flet";
   };
diff --git a/pkgs/development/python-modules/flet-desktop/default.nix b/pkgs/development/python-modules/flet-desktop/default.nix
index 13d0a0d9b6a9..61e340c61cfb 100644
--- a/pkgs/development/python-modules/flet-desktop/default.nix
+++ b/pkgs/development/python-modules/flet-desktop/default.nix
@@ -37,7 +37,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
-      lucasew
     ];
   };
 }
diff --git a/pkgs/development/python-modules/flet-web/default.nix b/pkgs/development/python-modules/flet-web/default.nix
index a0248b969690..f2e4583456f6 100644
--- a/pkgs/development/python-modules/flet-web/default.nix
+++ b/pkgs/development/python-modules/flet-web/default.nix
@@ -44,7 +44,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
-      lucasew
     ];
   };
 }
diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index 0e0a22f36ea9..cdf5e2e20934 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -93,7 +93,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       heyimnova
-      lucasew
     ];
     mainProgram = "flet";
   };
diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
index cdaf058abe3c..6498374e17fb 100644
--- a/pkgs/development/python-modules/hsh/default.nix
+++ b/pkgs/development/python-modules/hsh/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/chrissimpkins/hsh";
     downloadPage = "https://github.com/chrissimpkins/hsh/releases";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/minexr/default.nix b/pkgs/development/python-modules/minexr/default.nix
index 3a8435e72744..aa1fe13ee685 100644
--- a/pkgs/development/python-modules/minexr/default.nix
+++ b/pkgs/development/python-modules/minexr/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     description = "Minimal, standalone OpenEXR reader for single-part, uncompressed scan line files";
     homepage = "https://github.com/cheind/py-minexr";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/mouseinfo/default.nix b/pkgs/development/python-modules/mouseinfo/default.nix
index 1cf2449460a7..d19cc6fe82ae 100644
--- a/pkgs/development/python-modules/mouseinfo/default.nix
+++ b/pkgs/development/python-modules/mouseinfo/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage {
     description = "Application to display XY position and RGB color information for the pixel currently under the mouse. Works on Python 2 and 3";
     homepage = "https://github.com/asweigart/mouseinfo";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/naked/default.nix b/pkgs/development/python-modules/naked/default.nix
index b169b2e0a649..6d2e807c3055 100644
--- a/pkgs/development/python-modules/naked/default.nix
+++ b/pkgs/development/python-modules/naked/default.nix
@@ -109,6 +109,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/chrissimpkins/naked";
     downloadPage = "https://github.com/chrissimpkins/naked/tags";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
index 8c2f13122c90..930c1e5665d0 100644
--- a/pkgs/development/python-modules/opentsne/default.nix
+++ b/pkgs/development/python-modules/opentsne/default.nix
@@ -62,7 +62,7 @@ let
       homepage = "https://github.com/pavlin-policar/openTSNE";
       changelog = "https://github.com/pavlin-policar/openTSNE/releases/tag/v${version}";
       license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [ lucasew ];
+      maintainers = [ ];
     };
   };
 in
diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
index 57125a380d67..24d8f0c064cc 100644
--- a/pkgs/development/python-modules/pyautogui/default.nix
+++ b/pkgs/development/python-modules/pyautogui/default.nix
@@ -62,6 +62,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/asweigart/pyautogui";
     changelog = "https://github.com/asweigart/pyautogui/blob/${finalAttrs.src.rev}/CHANGES.txt";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/pygetwindow/default.nix b/pkgs/development/python-modules/pygetwindow/default.nix
index cccaf6629b9c..c9519b858ece 100644
--- a/pkgs/development/python-modules/pygetwindow/default.nix
+++ b/pkgs/development/python-modules/pygetwindow/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Simple, cross-platform module for obtaining GUI information on applications' windows";
     homepage = "https://github.com/asweigart/PyGetWindow";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
index 4e66ac7d9cf2..c5e3680e3574 100644
--- a/pkgs/development/python-modules/pyquaternion/default.nix
+++ b/pkgs/development/python-modules/pyquaternion/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     description = "Library for representing and using quaternions";
     homepage = "http://kieranwynn.github.io/pyquaternion/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyrect/default.nix b/pkgs/development/python-modules/pyrect/default.nix
index a5503cfd2215..251e5e1116cc 100644
--- a/pkgs/development/python-modules/pyrect/default.nix
+++ b/pkgs/development/python-modules/pyrect/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Simple module with a Rect class for Pygame-like rectangular areas";
     homepage = "https://github.com/asweigart/pyrect";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyscreeze/default.nix b/pkgs/development/python-modules/pyscreeze/default.nix
index ce819f7b2956..8205dd6a5bc6 100644
--- a/pkgs/development/python-modules/pyscreeze/default.nix
+++ b/pkgs/development/python-modules/pyscreeze/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage {
     description = "PyScreeze is a simple, cross-platform screenshot module for Python 2 and 3";
     homepage = "https://github.com/asweigart/pyscreeze";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytweening/default.nix b/pkgs/development/python-modules/pytweening/default.nix
index 21280b657deb..074af0424899 100644
--- a/pkgs/development/python-modules/pytweening/default.nix
+++ b/pkgs/development/python-modules/pytweening/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     description = "Set of tweening / easing functions implemented in Python";
     homepage = "https://github.com/asweigart/pytweening";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index c1b317c445e2..110ecca557c0 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     description = "Allows coroutines to be used in PyQt/PySide applications by providing an implementation of the PEP 3156 event-loop";
     homepage = "https://github.com/CabbageDevelopment/qasync";
     license = [ lib.licenses.bsd2 ];
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/rtfunicode/default.nix b/pkgs/development/python-modules/rtfunicode/default.nix
index 6f876d4ad45d..41c25a15a6e6 100644
--- a/pkgs/development/python-modules/rtfunicode/default.nix
+++ b/pkgs/development/python-modules/rtfunicode/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Encoder for unicode to RTF 1.5 command sequences";
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
     license = lib.licenses.bsd2;
     homepage = "https://github.com/mjpieters/rtfunicode";
     changelog = "https://github.com/mjpieters/rtfunicode/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/development/python-modules/serverfiles/default.nix b/pkgs/development/python-modules/serverfiles/default.nix
index 5e6670efaac5..d591c23b88c1 100644
--- a/pkgs/development/python-modules/serverfiles/default.nix
+++ b/pkgs/development/python-modules/serverfiles/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage (finalAttrs: {
     description = "Utility that accesses files on a HTTP server and stores them locally for reuse";
     homepage = "https://github.com/biolab/serverfiles";
     license = [ lib.licenses.gpl3Plus ];
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/trubar/default.nix b/pkgs/development/python-modules/trubar/default.nix
index 416aaf75c985..6ef9e9c2f649 100644
--- a/pkgs/development/python-modules/trubar/default.nix
+++ b/pkgs/development/python-modules/trubar/default.nix
@@ -39,6 +39,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/janezd/trubar";
     changelog = "https://github.com/janezd/trubar/releases/tag/${version}";
     license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.lucasew ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/yacs/default.nix b/pkgs/development/python-modules/yacs/default.nix
index e8b5d63afe00..fc6db5333b80 100644
--- a/pkgs/development/python-modules/yacs/default.nix
+++ b/pkgs/development/python-modules/yacs/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Yet Another Configuration System";
     homepage = "https://github.com/rbgirshick/yacs";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ lucasew ];
+    maintainers = [ ];
   };
 }
