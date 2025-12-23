From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] TREEWIDE: remove chuangzhu (inactive)
Date: Tue, 23 Dec 2025 20:52:19 +0000
Message-ID: <473670.patch.c291e18a1224@nixpkgs.nixlore.dev>
In-Reply-To: <473670@nixpkgs.nixlore.dev>
References: <473670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473670/commits/c291e18a1224f315b609d4646f15750e824e33f3
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix | 2 +-
 pkgs/by-name/bl/blackbox-terminal/package.nix               | 4 +---
 pkgs/by-name/de/denaro/package.nix                          | 1 -
 pkgs/by-name/ea/eaglemode/package.nix                       | 4 +---
 pkgs/by-name/ej/ejabberd/package.nix                        | 1 -
 pkgs/by-name/gt/gtuber/package.nix                          | 2 +-
 pkgs/by-name/he/headlines/package.nix                       | 2 +-
 pkgs/by-name/ii/iio-oscilloscope/package.nix                | 2 +-
 pkgs/by-name/ka/karlender/package.nix                       | 1 -
 pkgs/by-name/ko/komikku/package.nix                         | 1 -
 pkgs/by-name/li/libspelling/package.nix                     | 2 +-
 pkgs/by-name/na/nanovna-qt/package.nix                      | 2 +-
 pkgs/by-name/pi/pipeline/package.nix                        | 2 +-
 pkgs/by-name/po/portfolio-filemanager/package.nix           | 1 -
 pkgs/by-name/st/standardnotes/package.nix                   | 1 -
 pkgs/by-name/su/superd/package.nix                          | 1 -
 pkgs/by-name/ta/tangram/package.nix                         | 1 -
 pkgs/by-name/th/thumbdrives/package.nix                     | 1 -
 pkgs/by-name/tu/tuba/package.nix                            | 1 -
 pkgs/by-name/us/usbutils/package.nix                        | 1 -
 pkgs/by-name/vi/viu/package.nix                             | 1 -
 pkgs/by-name/wa/watchmate/package.nix                       | 2 +-
 pkgs/development/gnuradio-modules/fosphor/default.nix       | 2 +-
 pkgs/development/gnuradio-modules/lora_sdr/default.nix      | 2 +-
 pkgs/development/python-modules/curl-cffi/default.nix       | 1 -
 pkgs/development/python-modules/pure-protobuf/default.nix   | 2 +-
 pkgs/development/python-modules/py-libzfs/default.nix       | 2 +-
 27 files changed, 14 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
index 64d51a4392bf..6a54b7273388 100644
--- a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
+++ b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
@@ -102,7 +102,7 @@ buildNpmPackage rec {
   meta = {
     description = "Adds a hook that allows mpv to stream torrents";
     homepage = "https://github.com/mrxdst/webtorrent-mpv-hook";
-    maintainers = [ lib.maintainers.chuangzhu ];
+    maintainers = [ ];
     license = lib.licenses.isc;
   };
 }
diff --git a/pkgs/by-name/bl/blackbox-terminal/package.nix b/pkgs/by-name/bl/blackbox-terminal/package.nix
index 88d9aa36fa1c..569980243bb6 100644
--- a/pkgs/by-name/bl/blackbox-terminal/package.nix
+++ b/pkgs/by-name/bl/blackbox-terminal/package.nix
@@ -67,9 +67,7 @@ stdenv.mkDerivation {
     description = "Elegant and customizable terminal for GNOME";
     homepage = "https://gitlab.gnome.org/raggesilver/blackbox";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      chuangzhu
-    ];
+    maintainers = [ ];
     mainProgram = "blackbox";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/de/denaro/package.nix b/pkgs/by-name/de/denaro/package.nix
index 442593fbb582..ded6dc678bd6 100644
--- a/pkgs/by-name/de/denaro/package.nix
+++ b/pkgs/by-name/de/denaro/package.nix
@@ -70,7 +70,6 @@ buildDotnetModule rec {
     license = lib.licenses.mit;
     changelog = "https://github.com/nlogozzo/NickvisionMoney/releases/tag/${version}";
     maintainers = with lib.maintainers; [
-      chuangzhu
       kashw2
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index c9b48d69b5a3..136adf9f2843 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -144,9 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Zoomable User Interface";
     changelog = "https://eaglemode.sourceforge.net/ChangeLog.html";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      chuangzhu
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 7114fe139570..df86b6eda983 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -221,7 +221,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.ejabberd.im";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      chuangzhu
       toastal
     ];
   };
diff --git a/pkgs/by-name/gt/gtuber/package.nix b/pkgs/by-name/gt/gtuber/package.nix
index 750c7acdd7ff..8c738d3d7b37 100644
--- a/pkgs/by-name/gt/gtuber/package.nix
+++ b/pkgs/by-name/gt/gtuber/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     description = "GStreamer plugin for streaming videos from websites";
     homepage = "https://rafostar.github.io/gtuber/";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/he/headlines/package.nix b/pkgs/by-name/he/headlines/package.nix
index 46fb7bc3f323..75da81dd95a8 100644
--- a/pkgs/by-name/he/headlines/package.nix
+++ b/pkgs/by-name/he/headlines/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/caveman250/Headlines";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     mainProgram = "headlines";
   };
 }
diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
index f144b89da8e6..30eb8ec360d6 100644
--- a/pkgs/by-name/ii/iio-oscilloscope/package.nix
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "osc";
     license = lib.licenses.gpl2Only;
     changelog = "https://github.com/analogdevicesinc/iio-oscilloscope/releases/tag/v${finalAttrs.version}-master";
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
index 09a183858dd2..a82d1b202a6f 100644
--- a/pkgs/by-name/ka/karlender/package.nix
+++ b/pkgs/by-name/ka/karlender/package.nix
@@ -73,7 +73,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.gpl3Plus;
     mainProgram = "karlender";
     maintainers = with lib.maintainers; [
-      chuangzhu
       bot-wxt1221
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 8c2677519784..6882ffe08eaa 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -108,7 +108,6 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     changelog = "https://codeberg.org/valos/Komikku/releases/tag/v${version}";
     maintainers = with lib.maintainers; [
-      chuangzhu
       Gliczy
     ];
     teams = [ lib.teams.gnome-circle ];
diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
index 2fb121dad148..d1684bbae73b 100644
--- a/pkgs/by-name/li/libspelling/package.nix
+++ b/pkgs/by-name/li/libspelling/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/GNOME/libspelling";
     license = lib.licenses.lgpl21Plus;
     changelog = "https://gitlab.gnome.org/GNOME/libspelling/-/raw/${finalAttrs.version}/NEWS";
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     teams = [ lib.teams.gnome ];
   };
 })
diff --git a/pkgs/by-name/na/nanovna-qt/package.nix b/pkgs/by-name/na/nanovna-qt/package.nix
index 370e3d06fd5c..55130051bc03 100644
--- a/pkgs/by-name/na/nanovna-qt/package.nix
+++ b/pkgs/by-name/na/nanovna-qt/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     mainProgram = "vna_qt";
     license = lib.licenses.gpl2Only;
     changelog = "https://github.com/nanovna-v2/NanoVNA-QT/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index a1ef37c6b805..f822bc7147e0 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://mobile.schmidhuberj.de/pipeline";
     mainProgram = "tubefeeder";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/po/portfolio-filemanager/package.nix b/pkgs/by-name/po/portfolio-filemanager/package.nix
index de87e12285a1..7a247c6289c8 100644
--- a/pkgs/by-name/po/portfolio-filemanager/package.nix
+++ b/pkgs/by-name/po/portfolio-filemanager/package.nix
@@ -81,7 +81,6 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "dev.tchx84.Portfolio";
     maintainers = with lib.maintainers; [
       dotlambda
-      chuangzhu
     ];
   };
 }
diff --git a/pkgs/by-name/st/standardnotes/package.nix b/pkgs/by-name/st/standardnotes/package.nix
index 50d9fc34cc42..c60a0ea91152 100644
--- a/pkgs/by-name/st/standardnotes/package.nix
+++ b/pkgs/by-name/st/standardnotes/package.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       mgregoire
-      chuangzhu
       squalus
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
diff --git a/pkgs/by-name/su/superd/package.nix b/pkgs/by-name/su/superd/package.nix
index 6a66e9df9d74..ef9f54a11bd4 100644
--- a/pkgs/by-name/su/superd/package.nix
+++ b/pkgs/by-name/su/superd/package.nix
@@ -40,7 +40,6 @@ buildGoModule rec {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      chuangzhu
       wentam
     ];
   };
diff --git a/pkgs/by-name/ta/tangram/package.nix b/pkgs/by-name/ta/tangram/package.nix
index 2ec1bac118f5..98c6d722fa40 100644
--- a/pkgs/by-name/ta/tangram/package.nix
+++ b/pkgs/by-name/ta/tangram/package.nix
@@ -95,7 +95,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       austinbutler
-      chuangzhu
     ];
     teams = [ lib.teams.gnome-circle ];
   };
diff --git a/pkgs/by-name/th/thumbdrives/package.nix b/pkgs/by-name/th/thumbdrives/package.nix
index 9e41a3c7f4e3..5b2109877d54 100644
--- a/pkgs/by-name/th/thumbdrives/package.nix
+++ b/pkgs/by-name/th/thumbdrives/package.nix
@@ -58,7 +58,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://sr.ht/~martijnbraam/thumbdrives/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      chuangzhu
       Luflosi
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/tu/tuba/package.nix b/pkgs/by-name/tu/tuba/package.nix
index e17c50ca5491..17283e80cc33 100644
--- a/pkgs/by-name/tu/tuba/package.nix
+++ b/pkgs/by-name/tu/tuba/package.nix
@@ -121,7 +121,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Only;
     changelog = "https://github.com/GeopJr/Tuba/releases/tag/v${version}";
     maintainers = with lib.maintainers; [
-      chuangzhu
       donovanglover
     ];
     teams = [ lib.teams.gnome-circle ];
diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index 41d14132a730..c11636f88936 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation rec {
     description = "Tools for working with USB devices, such as lsusb";
     maintainers = with lib.maintainers; [
       cafkafk
-      chuangzhu
     ];
     license = with lib.licenses; [
       gpl2Only # manpages, usbreset
diff --git a/pkgs/by-name/vi/viu/package.nix b/pkgs/by-name/vi/viu/package.nix
index efa4c82aa48e..07d582d522ce 100644
--- a/pkgs/by-name/vi/viu/package.nix
+++ b/pkgs/by-name/vi/viu/package.nix
@@ -30,7 +30,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/atanunq/viu";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      chuangzhu
       sigmanificient
     ];
     mainProgram = "viu";
diff --git a/pkgs/by-name/wa/watchmate/package.nix b/pkgs/by-name/wa/watchmate/package.nix
index f9c69a854039..d9230dfd34b8 100644
--- a/pkgs/by-name/wa/watchmate/package.nix
+++ b/pkgs/by-name/wa/watchmate/package.nix
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/azymohliad/watchmate";
     changelog = "https://github.com/azymohliad/watchmate/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
index eafe57d57583..734793a78898 100644
--- a/pkgs/development/gnuradio-modules/fosphor/default.nix
+++ b/pkgs/development/gnuradio-modules/fosphor/default.nix
@@ -85,7 +85,7 @@ mkDerivation {
     '';
     homepage = "https://projects.osmocom.org/projects/sdr/wiki/Fosphor";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/gnuradio-modules/lora_sdr/default.nix b/pkgs/development/gnuradio-modules/lora_sdr/default.nix
index 18ac1fc65e2a..6ceb799b1281 100644
--- a/pkgs/development/gnuradio-modules/lora_sdr/default.nix
+++ b/pkgs/development/gnuradio-modules/lora_sdr/default.nix
@@ -54,7 +54,7 @@ mkDerivation {
     description = "Fully-functional GNU Radio software-defined radio (SDR) implementation of a LoRa transceiver";
     homepage = "https://www.epfl.ch/labs/tcl/resources-and-sw/lora-phy/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index 5875f4a29b9b..d0b89b09c84a 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -130,7 +130,6 @@ buildPythonPackage rec {
     homepage = "https://curl-cffi.readthedocs.io";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      chuangzhu
       sarahec
     ];
   };
diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
index cca171f08ee3..083516a89f2b 100644
--- a/pkgs/development/python-modules/pure-protobuf/default.nix
+++ b/pkgs/development/python-modules/pure-protobuf/default.nix
@@ -51,6 +51,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/eigenein/protobuf";
     changelog = "https://github.com/eigenein/protobuf/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
index 3b6395232ec4..635e8ccd8b4e 100644
--- a/pkgs/development/python-modules/py-libzfs/default.nix
+++ b/pkgs/development/python-modules/py-libzfs/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     description = "Python libzfs bindings";
     homepage = "https://github.com/truenas/py-libzfs";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     # The project also supports macOS (OpenZFS on OSX, O3X), FreeBSD and OpenSolaris
     # I don't have a machine to test out, thus only packaged for Linux
     platforms = lib.platforms.linux;
