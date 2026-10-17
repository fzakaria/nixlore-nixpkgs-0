From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename carlossless to karstx
Date: Sat, 17 Oct 2026 11:48:31 +0000
Message-ID: <575221.patch.0166803a591f@nixpkgs.nixlore.dev>
In-Reply-To: <575221@nixpkgs.nixlore.dev>
References: <575221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575221/commits/0166803a591f312e9ae84041507c831b95daf25c
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 14 +++++++-------
 pkgs/by-name/as/astyle/package.nix                 |  2 +-
 pkgs/by-name/bl/blackmagic/package.nix             |  2 +-
 pkgs/by-name/bm/bmputil/package.nix                |  2 +-
 pkgs/by-name/ds/dsview/package.nix                 |  2 +-
 pkgs/by-name/e1/e1s/package.nix                    |  2 +-
 pkgs/by-name/ki/kitty-bin/package.nix              |  2 +-
 pkgs/by-name/pa/packetry/package.nix               |  2 +-
 pkgs/by-name/q2/q2repro/package.nix                |  2 +-
 pkgs/by-name/sb/sby/package.nix                    |  2 +-
 pkgs/by-name/sc/scopehal-apps/package.nix          |  2 +-
 pkgs/by-name/sv/sv-lang/package.nix                |  2 +-
 pkgs/by-name/sv/sv-lang_10/package.nix             |  2 +-
 pkgs/by-name/sv/sv-lang_9/package.nix              |  2 +-
 pkgs/by-name/uh/uhubctl/package.nix                |  2 +-
 pkgs/by-name/ve/verilator/package.nix              |  2 +-
 pkgs/by-name/yo/yosys/package.nix                  |  2 +-
 .../python-modules/apollo-fpga/default.nix         |  2 +-
 .../python-modules/cynthion/default.nix            |  2 +-
 .../python-modules/facedancer/default.nix          |  2 +-
 .../python-modules/luna-soc/default.nix            |  2 +-
 .../python-modules/luna-usb/default.nix            |  2 +-
 .../development/python-modules/pygreat/default.nix |  2 +-
 .../python-modules/usb-protocol/default.nix        |  2 +-
 24 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d1dfccca6e08..67b6af2d4aa2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4821,13 +4821,6 @@
     githubId = 686190;
     name = "Carlos D'Agostino";
   };
-  carlossless = {
-    email = "contact@carlossless.io";
-    matrix = "@carlossless:matrix.org";
-    github = "carlossless";
-    githubId = 498906;
-    name = "Karolis Stasaitis";
-  };
   carlostome = {
     name = "Carlos Tomé Cortiñas";
     github = "carlostome";
@@ -14959,6 +14952,13 @@
     email = "nixos@karpfen.dev";
     matrix = "@karpfen:matrix.org";
   };
+  karstx = {
+    email = "contact@karstx.net";
+    matrix = "@karstx:matrix.org";
+    github = "karstx";
+    githubId = 498906;
+    name = "Karolis Stasaitis";
+  };
   kashw2 = {
     email = "supra4keanu@hotmail.com";
     github = "kashw2";
diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index 0596b9013fa7..f3ca7988e748 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "astyle";
     homepage = "https://astyle.sourceforge.net/";
     license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/bl/blackmagic/package.nix b/pkgs/by-name/bl/blackmagic/package.nix
index c6d756d18655..cc1d0d6963b6 100644
--- a/pkgs/by-name/bl/blackmagic/package.nix
+++ b/pkgs/by-name/bl/blackmagic/package.nix
@@ -136,7 +136,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       pjones
       sorki
-      carlossless
+      karstx
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
index 0e5219a009fc..a253d8aa90cf 100644
--- a/pkgs/by-name/bm/bmputil/package.nix
+++ b/pkgs/by-name/bm/bmputil/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "bmputil-cli";
     maintainers = [
       lib.maintainers.shimun
-      lib.maintainers.carlossless
+      lib.maintainers.karstx
     ];
   };
 }
diff --git a/pkgs/by-name/ds/dsview/package.nix b/pkgs/by-name/ds/dsview/package.nix
index 939193198248..0912c3358ba6 100644
--- a/pkgs/by-name/ds/dsview/package.nix
+++ b/pkgs/by-name/ds/dsview/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       bachp
-      carlossless
+      karstx
     ];
   };
 })
diff --git a/pkgs/by-name/e1/e1s/package.nix b/pkgs/by-name/e1/e1s/package.nix
index 6cefad52e851..b8737e517c1d 100644
--- a/pkgs/by-name/e1/e1s/package.nix
+++ b/pkgs/by-name/e1/e1s/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "e1s";
     maintainers = with lib.maintainers; [
       zelkourban
-      carlossless
+      karstx
     ];
   };
 })
diff --git a/pkgs/by-name/ki/kitty-bin/package.nix b/pkgs/by-name/ki/kitty-bin/package.nix
index d9fff66f8e59..8134ef3142d2 100644
--- a/pkgs/by-name/ki/kitty-bin/package.nix
+++ b/pkgs/by-name/ki/kitty-bin/package.nix
@@ -46,6 +46,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.darwin;
     mainProgram = "kitty";
     mainDarwinApp = "kitty.app";
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 })
diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
index ca9f36a9e9cb..b4d8de2d64fb 100644
--- a/pkgs/by-name/pa/packetry/package.nix
+++ b/pkgs/by-name/pa/packetry/package.nix
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "USB 2.0 protocol analysis application for use with Cynthion";
     homepage = "https://github.com/greatscottgadgets/packetry";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
     mainProgram = "packetry";
     mainDarwinApp = "Packetry.app";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/q2/q2repro/package.nix b/pkgs/by-name/q2/q2repro/package.nix
index 10e5b6d2b67e..a08127a318be 100644
--- a/pkgs/by-name/q2/q2repro/package.nix
+++ b/pkgs/by-name/q2/q2repro/package.nix
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fork of Q2PRO designed to be a drop-in replacement of the Kex Quake II re-release engine";
     homepage = "https://github.com/Paril/q2repro";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
     platforms = lib.platforms.unix;
     mainProgram = "q2repro";
   };
diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
index 5dbe0043e237..d8c78710e2af 100644
--- a/pkgs/by-name/sb/sby/package.nix
+++ b/pkgs/by-name/sb/sby/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      carlossless
+      karstx
     ];
     mainProgram = "sby";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index ac7a139465e0..ecc9c9a8f7ec 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation {
     mainDarwinApp = "ngscopeclient.app";
     maintainers = with lib.maintainers; [
       bgamari
-      carlossless
+      karstx
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 6d2e300dbd3a..2c4f3a7b48a0 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sharzy
-      carlossless
+      karstx
     ];
     mainProgram = "slang";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/sv/sv-lang_10/package.nix b/pkgs/by-name/sv/sv-lang_10/package.nix
index a39776877f13..412b773e0859 100644
--- a/pkgs/by-name/sv/sv-lang_10/package.nix
+++ b/pkgs/by-name/sv/sv-lang_10/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sharzy
-      carlossless
+      karstx
       gonsolo
     ];
     mainProgram = "slang";
diff --git a/pkgs/by-name/sv/sv-lang_9/package.nix b/pkgs/by-name/sv/sv-lang_9/package.nix
index 10db6d97665e..2467e344dd09 100644
--- a/pkgs/by-name/sv/sv-lang_9/package.nix
+++ b/pkgs/by-name/sv/sv-lang_9/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sharzy
-      carlossless
+      karstx
     ];
     mainProgram = "slang";
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/uh/uhubctl/package.nix b/pkgs/by-name/uh/uhubctl/package.nix
index 51cdab323f2d..81c1c720f7f1 100644
--- a/pkgs/by-name/uh/uhubctl/package.nix
+++ b/pkgs/by-name/uh/uhubctl/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       prusnak
-      carlossless
+      karstx
     ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "uhubctl";
diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index 9bc55e1db2c9..017f8c97410b 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       thoughtpolice
-      carlossless
+      karstx
     ];
   };
 })
diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index bc10c613e542..87ee160919e8 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       Luflosi
       gonsolo
-      carlossless
+      karstx
     ];
   };
 })
diff --git a/pkgs/development/python-modules/apollo-fpga/default.nix b/pkgs/development/python-modules/apollo-fpga/default.nix
index 082c6fdfd6ef..e91be3159666 100644
--- a/pkgs/development/python-modules/apollo-fpga/default.nix
+++ b/pkgs/development/python-modules/apollo-fpga/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage rec {
     description = "Microcontroller-based FPGA / JTAG programmer";
     homepage = "https://github.com/greatscottgadgets/apollo";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 }
diff --git a/pkgs/development/python-modules/cynthion/default.nix b/pkgs/development/python-modules/cynthion/default.nix
index ab508ccc66d6..12c528796b85 100644
--- a/pkgs/development/python-modules/cynthion/default.nix
+++ b/pkgs/development/python-modules/cynthion/default.nix
@@ -124,6 +124,6 @@ buildPythonPackage {
     homepage = "https://github.com/greatscottgadgets/cynthion";
     changelog = "https://github.com/greatscottgadgets/cynthion/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 }
diff --git a/pkgs/development/python-modules/facedancer/default.nix b/pkgs/development/python-modules/facedancer/default.nix
index 9a9d01ba1906..b8bf3e2e8f3e 100644
--- a/pkgs/development/python-modules/facedancer/default.nix
+++ b/pkgs/development/python-modules/facedancer/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       mog
-      carlossless
+      karstx
     ];
     # https://github.com/greatscottgadgets/facedancer/issues/172
     broken = pythonAtLeast "3.14";
diff --git a/pkgs/development/python-modules/luna-soc/default.nix b/pkgs/development/python-modules/luna-soc/default.nix
index 9c702bf0f72d..4898f69293c7 100644
--- a/pkgs/development/python-modules/luna-soc/default.nix
+++ b/pkgs/development/python-modules/luna-soc/default.nix
@@ -54,6 +54,6 @@ buildPythonPackage rec {
     description = "Amaranth HDL library for building USB-capable SoC designs";
     homepage = "https://github.com/greatscottgadgets/luna-soc";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 }
diff --git a/pkgs/development/python-modules/luna-usb/default.nix b/pkgs/development/python-modules/luna-usb/default.nix
index 460fa5115669..deb6d2b13290 100644
--- a/pkgs/development/python-modules/luna-usb/default.nix
+++ b/pkgs/development/python-modules/luna-usb/default.nix
@@ -67,6 +67,6 @@ buildPythonPackage rec {
     description = "Amaranth HDL framework for monitoring, hacking, and developing USB devices";
     homepage = "https://github.com/greatscottgadgets/luna";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 }
diff --git a/pkgs/development/python-modules/pygreat/default.nix b/pkgs/development/python-modules/pygreat/default.nix
index bee64dd72b55..a84f9de26f2e 100644
--- a/pkgs/development/python-modules/pygreat/default.nix
+++ b/pkgs/development/python-modules/pygreat/default.nix
@@ -40,6 +40,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/greatscottgadgets/libgreat/";
     changelog = "https://github.com/greatscottgadgets/libgreat/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 }
diff --git a/pkgs/development/python-modules/usb-protocol/default.nix b/pkgs/development/python-modules/usb-protocol/default.nix
index 00a93372fb32..f65d1d9ee93f 100644
--- a/pkgs/development/python-modules/usb-protocol/default.nix
+++ b/pkgs/development/python-modules/usb-protocol/default.nix
@@ -50,6 +50,6 @@ buildPythonPackage rec {
     description = "Python library providing utilities, data structures, constants, parsers, and tools for working with the USB protocol";
     homepage = "https://github.com/greatscottgadgets/python-usb-protocol";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ carlossless ];
+    maintainers = with lib.maintainers; [ karstx ];
   };
 }
