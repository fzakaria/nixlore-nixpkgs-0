From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove yuuyins
Date: Sat, 13 Sep 2025 16:36:20 +0000
Message-ID: <442662.patch.fae62a354f92@nixpkgs.nixlore.dev>
In-Reply-To: <442662@nixpkgs.nixlore.dev>
References: <442662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442662/commits/fae62a354f9206ddb2844317bc91e1201093edfa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totally inactive on GitHub since 2023.
---
 maintainers/maintainer-list.nix                           | 8 --------
 pkgs/by-name/br/brmodelo/package.nix                      | 2 +-
 pkgs/by-name/jf/jflap/package.nix                         | 1 -
 pkgs/by-name/md/mdbook-epub/package.nix                   | 1 -
 pkgs/by-name/ni/nix-tour/package.nix                      | 1 -
 pkgs/by-name/st/stargate-libcds/package.nix               | 2 +-
 pkgs/by-name/st/strictdoc/package.nix                     | 2 +-
 pkgs/by-name/sv/svgcleaner/package.nix                    | 2 +-
 pkgs/by-name/zi/zix/package.nix                           | 2 +-
 pkgs/by-name/zr/zrythm/package.nix                        | 1 -
 pkgs/development/libraries/libsbsms/common.nix            | 2 +-
 pkgs/development/python-modules/datauri/default.nix       | 2 +-
 .../python-modules/django-debug-toolbar/default.nix       | 2 +-
 pkgs/development/python-modules/pymarshal/default.nix     | 2 +-
 pkgs/development/python-modules/reqif/default.nix         | 2 +-
 pkgs/development/python-modules/textx/default.nix         | 2 +-
 pkgs/development/python-modules/wavefile/default.nix      | 2 +-
 17 files changed, 12 insertions(+), 24 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dc243490f1a1..5a41ef8c441c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28592,14 +28592,6 @@
     githubId = 37774475;
     name = "Yusuf Duran";
   };
-  yuu = {
-    email = "yuunix@grrlz.net";
-    matrix = "@yuu:matrix.org";
-    github = "yuuyins";
-    githubId = 86538850;
-    name = "Yuu Yin";
-    keys = [ { fingerprint = "9F19 3AE8 AA25 647F FC31  46B5 416F 303B 43C2 0AC3"; } ];
-  };
   yvan-sraka = {
     email = "yvan@sraka.xyz";
     github = "yvan-sraka";
diff --git a/pkgs/by-name/br/brmodelo/package.nix b/pkgs/by-name/br/brmodelo/package.nix
index 409b2e82cabb..05091a73916c 100644
--- a/pkgs/by-name/br/brmodelo/package.nix
+++ b/pkgs/by-name/br/brmodelo/package.nix
@@ -127,6 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/chcandido/brModelo";
     license = licenses.gpl3;
     mainProgram = "brmodelo";
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
   };
 })
diff --git a/pkgs/by-name/jf/jflap/package.nix b/pkgs/by-name/jf/jflap/package.nix
index fbc7a152c8ce..8f40b8794261 100644
--- a/pkgs/by-name/jf/jflap/package.nix
+++ b/pkgs/by-name/jf/jflap/package.nix
@@ -67,7 +67,6 @@ stdenvNoCC.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     maintainers = with maintainers; [
       grnnja
-      yuu
     ];
     platforms = jre8.meta.platforms;
   };
diff --git a/pkgs/by-name/md/mdbook-epub/package.nix b/pkgs/by-name/md/mdbook-epub/package.nix
index 47ba7ab77374..45824e68e41c 100644
--- a/pkgs/by-name/md/mdbook-epub/package.nix
+++ b/pkgs/by-name/md/mdbook-epub/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://michael-f-bryan.github.io/mdbook-epub";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      yuu
       matthiasbeyer
     ];
   };
diff --git a/pkgs/by-name/ni/nix-tour/package.nix b/pkgs/by-name/ni/nix-tour/package.nix
index 53d9124ff435..4fb5d9121f93 100644
--- a/pkgs/by-name/ni/nix-tour/package.nix
+++ b/pkgs/by-name/ni/nix-tour/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [
       qknight
-      yuu
     ];
     mainProgram = "nix-tour";
   };
diff --git a/pkgs/by-name/st/stargate-libcds/package.nix b/pkgs/by-name/st/stargate-libcds/package.nix
index 362abbd11d16..b39821e94c8d 100644
--- a/pkgs/by-name/st/stargate-libcds/package.nix
+++ b/pkgs/by-name/st/stargate-libcds/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "C data structure library";
     homepage = "https://github.com/stargateaudio/libcds";
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
     license = licenses.lgpl3Only;
   };
 }
diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index 9e234753ccc9..da8f4ba31267 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -76,7 +76,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/strictdoc-project/strictdoc";
     changelog = "https://github.com/strictdoc-project/strictdoc/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ yuu ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "strictdoc";
   };
 }
diff --git a/pkgs/by-name/sv/svgcleaner/package.nix b/pkgs/by-name/sv/svgcleaner/package.nix
index 2cb0a2c60345..dfcc36d40cea 100644
--- a/pkgs/by-name/sv/svgcleaner/package.nix
+++ b/pkgs/by-name/sv/svgcleaner/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/RazrFalcon/SVGCleaner";
     changelog = "https://github.com/RazrFalcon/svgcleaner/releases";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
     mainProgram = "svgcleaner";
   };
 }
diff --git a/pkgs/by-name/zi/zix/package.nix b/pkgs/by-name/zi/zix/package.nix
index 4aefc8fbecb2..e9a57e08a99a 100644
--- a/pkgs/by-name/zi/zix/package.nix
+++ b/pkgs/by-name/zi/zix/package.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation rec {
     changelog = "https://gitlab.com/drobilla/zix/-/blob/${src.rev}/NEWS";
     license = licenses.isc;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
index a61eef83bc09..df928b135fd3 100644
--- a/pkgs/by-name/zr/zrythm/package.nix
+++ b/pkgs/by-name/zr/zrythm/package.nix
@@ -208,7 +208,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       tshaynik
       magnetophon
-      yuu
       astavie
       PowerUser64
     ];
diff --git a/pkgs/development/libraries/libsbsms/common.nix b/pkgs/development/libraries/libsbsms/common.nix
index d1144ce2759c..a4e5e72a4518 100644
--- a/pkgs/development/libraries/libsbsms/common.nix
+++ b/pkgs/development/libraries/libsbsms/common.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   meta = {
     inherit homepage;
     description = "Subband sinusoidal modeling library for time stretching and pitch scaling audio";
-    maintainers = with lib.maintainers; [ yuu ];
+    maintainers = with lib.maintainers; [ ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/development/python-modules/datauri/default.nix b/pkgs/development/python-modules/datauri/default.nix
index 87da3ec656d3..a2b40cab29f9 100644
--- a/pkgs/development/python-modules/datauri/default.nix
+++ b/pkgs/development/python-modules/datauri/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/fcurella/python-datauri";
     changelog = "https://github.com/fcurella/python-datauri/releases/tag/${src.tag}";
     license = licenses.unlicense;
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
index a497e80beb69..49a94dfe4487 100644
--- a/pkgs/development/python-modules/django-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-debug-toolbar/default.nix
@@ -70,6 +70,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jazzband/django-debug-toolbar";
     changelog = "https://django-debug-toolbar.readthedocs.io/en/latest/changes.html";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pymarshal/default.nix b/pkgs/development/python-modules/pymarshal/default.nix
index 95acb47df0c0..b95074abb86b 100644
--- a/pkgs/development/python-modules/pymarshal/default.nix
+++ b/pkgs/development/python-modules/pymarshal/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python data serialization library";
     homepage = "https://github.com/stargateaudio/pymarshal";
-    maintainers = with lib.maintainers; [ yuu ];
+    maintainers = with lib.maintainers; [ ];
     license = lib.licenses.bsd2;
   };
 }
diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
index 884c0905e21e..308e6bc15233 100644
--- a/pkgs/development/python-modules/reqif/default.nix
+++ b/pkgs/development/python-modules/reqif/default.nix
@@ -49,6 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/strictdoc-project/reqif";
     changelog = "https://github.com/strictdoc-project/reqif/releases/tag/${src.tag}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index cffd4d5483f2..41d6f6e6596f 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -62,7 +62,7 @@ let
       mainProgram = "textx";
       homepage = "https://github.com/textx/textx/";
       license = licenses.mit;
-      maintainers = with maintainers; [ yuu ];
+      maintainers = with maintainers; [ ];
     };
   };
 
diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
index c36b099f26d0..3634732ca7e3 100644
--- a/pkgs/development/python-modules/wavefile/default.nix
+++ b/pkgs/development/python-modules/wavefile/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     description = "Pythonic libsndfile wrapper to read and write audio files";
     homepage = "https://github.com/vokimon/python-wavefile";
     changelog = "https://github.com/vokimon/python-wavefile#version-history";
-    maintainers = with maintainers; [ yuu ];
+    maintainers = with maintainers; [ ];
     license = licenses.gpl3Plus;
   };
 }
