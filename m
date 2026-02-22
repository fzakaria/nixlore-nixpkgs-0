From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop dezgeg
Date: Sun, 22 Feb 2026 11:45:32 +0000
Message-ID: <493007.patch.59364fb99a50@nixpkgs.nixlore.dev>
In-Reply-To: <493007@nixpkgs.nixlore.dev>
References: <493007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493007/commits/59364fb99a50b5395a7632c1a694203c36db7862
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                         | 6 ------
 pkgs/by-name/am/amoeba-data/package.nix                 | 2 +-
 pkgs/by-name/am/amoeba/package.nix                      | 2 +-
 pkgs/by-name/ba/bastet/package.nix                      | 2 +-
 pkgs/by-name/bm/bmaptool/package.nix                    | 2 +-
 pkgs/by-name/ck/ckbcomp/package.nix                     | 2 +-
 pkgs/by-name/di/diffoscope/package.nix                  | 1 -
 pkgs/by-name/dt/dtc/package.nix                         | 2 +-
 pkgs/by-name/es/esptool-ck/package.nix                  | 2 +-
 pkgs/by-name/es/esptool/package.nix                     | 1 -
 pkgs/by-name/et/eternal-terminal/package.nix            | 1 -
 pkgs/by-name/fi/filebench/package.nix                   | 2 +-
 pkgs/by-name/fs/fsmark/package.nix                      | 2 +-
 pkgs/by-name/fs/fsmon/package.nix                       | 2 +-
 pkgs/by-name/gn/gnu-config/package.nix                  | 1 -
 pkgs/by-name/i2/i2c-tools/package.nix                   | 2 +-
 pkgs/by-name/km/kmscube/package.nix                     | 2 +-
 pkgs/by-name/lc/lcov/package.nix                        | 2 +-
 pkgs/by-name/li/libnsl/package.nix                      | 2 +-
 pkgs/by-name/li/libraspberrypi/package.nix              | 1 -
 pkgs/by-name/li/linuxquota/package.nix                  | 2 +-
 pkgs/by-name/ls/lsof/package.nix                        | 2 +-
 pkgs/by-name/me/memtester/package.nix                   | 2 +-
 pkgs/by-name/mi/ministat/package.nix                    | 2 +-
 pkgs/by-name/mm/mmc-utils/package.nix                   | 2 +-
 pkgs/by-name/nt/ntfs3g/package.nix                      | 2 +-
 pkgs/by-name/re/read-edid/package.nix                   | 2 +-
 pkgs/by-name/si/sidplayfp/package.nix                   | 1 -
 pkgs/by-name/si/simg2img/package.nix                    | 1 -
 pkgs/by-name/sn/sng/package.nix                         | 3 +--
 pkgs/by-name/st/streamlink/package.nix                  | 1 -
 pkgs/by-name/tr/trinity/package.nix                     | 2 +-
 pkgs/by-name/xf/xfsprogs/package.nix                    | 1 -
 pkgs/by-name/xf/xfstests/package.nix                    | 2 +-
 pkgs/by-name/yl/yle-dl/package.nix                      | 2 +-
 pkgs/misc/uboot/default.nix                             | 1 -
 pkgs/os-specific/linux/firmware/raspberrypi/default.nix | 2 +-
 pkgs/tools/graphics/rocket/default.nix                  | 2 +-
 pkgs/top-level/release-cross.nix                        | 2 +-
 39 files changed, 28 insertions(+), 45 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1a5fafe77b21..6787418d1e8a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6583,12 +6583,6 @@
     githubId = 4951663;
     name = "Morgan Helton";
   };
-  dezgeg = {
-    email = "tuomas.tynkkynen@iki.fi";
-    github = "dezgeg";
-    githubId = 579369;
-    name = "Tuomas Tynkkynen";
-  };
   dezren39 = {
     email = "drewrypope@gmail.com";
     github = "dezren39";
diff --git a/pkgs/by-name/am/amoeba-data/package.nix b/pkgs/by-name/am/amoeba-data/package.nix
index 2803d8d46728..ddda011661d8 100644
--- a/pkgs/by-name/am/amoeba-data/package.nix
+++ b/pkgs/by-name/am/amoeba-data/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast-paced, polished OpenGL demonstration by Excess (data files)";
     homepage = "https://packages.qa.debian.org/a/amoeba-data.html";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/am/amoeba/package.nix b/pkgs/by-name/am/amoeba/package.nix
index d90130bc7ee0..121416782031 100644
--- a/pkgs/by-name/am/amoeba/package.nix
+++ b/pkgs/by-name/am/amoeba/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Fast-paced, polished OpenGL demonstration by Excess";
     homepage = "https://packages.qa.debian.org/a/amoeba.html";
     license = lib.licenses.gpl2Only; # Engine is GPLv2, data files in amoeba-data nonfree
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ba/bastet/package.nix b/pkgs/by-name/ba/bastet/package.nix
index 7dba2a7eb54a..6d74a04467ca 100644
--- a/pkgs/by-name/ba/bastet/package.nix
+++ b/pkgs/by-name/ba/bastet/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "bastet";
     homepage = "http://fph.altervista.org/prog/bastet.html";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/bm/bmaptool/package.nix b/pkgs/by-name/bm/bmaptool/package.nix
index 16185e67eaf9..3a7a7922e976 100644
--- a/pkgs/by-name/bm/bmaptool/package.nix
+++ b/pkgs/by-name/bm/bmaptool/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "BMAP Tools";
     homepage = "https://github.com/yoctoproject/bmaptool";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "bmaptool";
   };
diff --git a/pkgs/by-name/ck/ckbcomp/package.nix b/pkgs/by-name/ck/ckbcomp/package.nix
index c62a20fa3f5d..124e3dff2dca 100644
--- a/pkgs/by-name/ck/ckbcomp/package.nix
+++ b/pkgs/by-name/ck/ckbcomp/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Compiles a XKB keyboard description to a keymap suitable for loadkeys";
     homepage = "https://salsa.debian.org/installer-team/console-setup";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "ckbcomp";
   };
diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 65fe0363f261..a803809da717 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -343,7 +343,6 @@ python.pkgs.buildPythonApplication rec {
     changelog = "https://diffoscope.org/news/diffoscope-${version}-released/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      dezgeg
       danielfullmer
       raitobezarius
     ];
diff --git a/pkgs/by-name/dt/dtc/package.nix b/pkgs/by-name/dt/dtc/package.nix
index cacf69249b47..ae581df6a81c 100644
--- a/pkgs/by-name/dt/dtc/package.nix
+++ b/pkgs/by-name/dt/dtc/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Device Tree Compiler";
     homepage = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git";
     license = lib.licenses.gpl2Plus; # dtc itself is GPLv2, libfdt is dual GPL/BSD
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "dtc";
   };
diff --git a/pkgs/by-name/es/esptool-ck/package.nix b/pkgs/by-name/es/esptool-ck/package.nix
index adf84ba5ce4b..f0f32f59596c 100644
--- a/pkgs/by-name/es/esptool-ck/package.nix
+++ b/pkgs/by-name/es/esptool-ck/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "ESP8266/ESP32 build helper tool";
     homepage = "https://github.com/igrr/esptool-ck";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "esptool";
   };
diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index 9b60852f3b9d..45f3f22498cb 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -116,7 +116,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/espressif/esptool";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      dezgeg
       dotlambda
     ];
     platforms = with lib.platforms; linux ++ darwin;
diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index cfcc629d5e26..9068f6dc7d01 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/MisterTea/EternalTerminal/releases/tag/et-v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      dezgeg
       jshort
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
diff --git a/pkgs/by-name/fi/filebench/package.nix b/pkgs/by-name/fi/filebench/package.nix
index 21ea332c3fae..ed608e49aac3 100644
--- a/pkgs/by-name/fi/filebench/package.nix
+++ b/pkgs/by-name/fi/filebench/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "File system and storage benchmark that can generate both micro and macro workloads";
     homepage = "https://sourceforge.net/projects/filebench/";
     license = lib.licenses.cddl;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "filebench";
   };
diff --git a/pkgs/by-name/fs/fsmark/package.nix b/pkgs/by-name/fs/fsmark/package.nix
index d8fc32a2c0b1..3bac9f45c3f6 100644
--- a/pkgs/by-name/fs/fsmark/package.nix
+++ b/pkgs/by-name/fs/fsmark/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Synchronous write workload file system benchmark";
     homepage = "https://sourceforge.net/projects/fsmark/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "fs_mark";
   };
diff --git a/pkgs/by-name/fs/fsmon/package.nix b/pkgs/by-name/fs/fsmon/package.nix
index de9a0ff6b586..94cba5a2d837 100644
--- a/pkgs/by-name/fs/fsmon/package.nix
+++ b/pkgs/by-name/fs/fsmon/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/nowsecure/fsmon";
     changelog = "https://github.com/nowsecure/fsmon/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "fsmon";
   };
diff --git a/pkgs/by-name/gn/gnu-config/package.nix b/pkgs/by-name/gn/gnu-config/package.nix
index cbabe904f349..58d60db41fb7 100644
--- a/pkgs/by-name/gn/gnu-config/package.nix
+++ b/pkgs/by-name/gn/gnu-config/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation {
     #   the same distribution terms that you use for the rest of that
     #   program.
     maintainers = with lib.maintainers; [
-      dezgeg
       emilytrau
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/i2/i2c-tools/package.nix b/pkgs/by-name/i2/i2c-tools/package.nix
index fa015ee797fa..ea19ebdf0517 100644
--- a/pkgs/by-name/i2/i2c-tools/package.nix
+++ b/pkgs/by-name/i2/i2c-tools/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Plus
       gpl2Plus
     ];
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/km/kmscube/package.nix b/pkgs/by-name/km/kmscube/package.nix
index 30cdae1ff66c..d6adff030206 100644
--- a/pkgs/by-name/km/kmscube/package.nix
+++ b/pkgs/by-name/km/kmscube/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     description = "Example OpenGL app using KMS/GBM";
     homepage = "https://gitlab.freedesktop.org/mesa/kmscube";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/lc/lcov/package.nix b/pkgs/by-name/lc/lcov/package.nix
index 084152895912..d4e73362b829 100644
--- a/pkgs/by-name/lc/lcov/package.nix
+++ b/pkgs/by-name/lc/lcov/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/linux-test-project/lcov/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
 
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/li/libnsl/package.nix b/pkgs/by-name/li/libnsl/package.nix
index 30e91035a7d8..2a7ab1f903d1 100644
--- a/pkgs/by-name/li/libnsl/package.nix
+++ b/pkgs/by-name/li/libnsl/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Client interface library for NIS(YP) and NIS+";
     homepage = "https://github.com/thkukuk/libnsl";
     license = lib.licenses.lgpl21;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/li/libraspberrypi/package.nix b/pkgs/by-name/li/libraspberrypi/package.nix
index 00ad3ed53c78..b9939b7d4c6e 100644
--- a/pkgs/by-name/li/libraspberrypi/package.nix
+++ b/pkgs/by-name/li/libraspberrypi/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation {
       "x86_64-linux"
     ];
     maintainers = with lib.maintainers; [
-      dezgeg
       tkerber
     ];
   };
diff --git a/pkgs/by-name/li/linuxquota/package.nix b/pkgs/by-name/li/linuxquota/package.nix
index 5154aa27b82d..dc908bd4ef97 100644
--- a/pkgs/by-name/li/linuxquota/package.nix
+++ b/pkgs/by-name/li/linuxquota/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/linuxquota/";
     license = lib.licenses.gpl2Plus; # With some files being BSD as an exception
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
index 8976e83d5069..5b9b5f0af6d4 100644
--- a/pkgs/by-name/ls/lsof/package.nix
+++ b/pkgs/by-name/ls/lsof/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
       from it).
     '';
     license = lib.licenses.lsof;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/me/memtester/package.nix b/pkgs/by-name/me/memtester/package.nix
index b0a9a4f62949..d0929ec5583a 100644
--- a/pkgs/by-name/me/memtester/package.nix
+++ b/pkgs/by-name/me/memtester/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Userspace utility for testing the memory subsystem for faults";
     homepage = "http://pyropus.ca/software/memtester/";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "memtester";
   };
diff --git a/pkgs/by-name/mi/ministat/package.nix b/pkgs/by-name/mi/ministat/package.nix
index 2cef20febb7b..2940a6b7aec7 100644
--- a/pkgs/by-name/mi/ministat/package.nix
+++ b/pkgs/by-name/mi/ministat/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple tool for statistical comparison of data sets";
     homepage = "https://git.decadent.org.uk/gitweb/?p=ministat.git";
     license = lib.licenses.beerware;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "ministat";
   };
diff --git a/pkgs/by-name/mm/mmc-utils/package.nix b/pkgs/by-name/mm/mmc-utils/package.nix
index fe5c5be58285..c5b9267f9ce7 100644
--- a/pkgs/by-name/mm/mmc-utils/package.nix
+++ b/pkgs/by-name/mm/mmc-utils/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "mmc";
     homepage = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git/";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index 0be3d7f7235a..df33a3abac77 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/tuxera/ntfs-3g";
     description = "FUSE-based NTFS driver with full write support";
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     mainProgram = "ntfs-3g";
     platforms = with lib.platforms; darwin ++ linux;
     license = with lib.licenses; [
diff --git a/pkgs/by-name/re/read-edid/package.nix b/pkgs/by-name/re/read-edid/package.nix
index 313e9968fcd4..633e8389dc7d 100644
--- a/pkgs/by-name/re/read-edid/package.nix
+++ b/pkgs/by-name/re/read-edid/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool for reading and parsing EDID data from monitors";
     homepage = "http://www.polypux.org/projects/read-edid/";
     license = lib.licenses.bsd2; # Quoted: "This is an unofficial license. Let's call it BSD-like."
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index e42ee4771568..348defd9f2eb 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ gpl2Plus ];
     mainProgram = "sidplayfp";
     maintainers = with lib.maintainers; [
-      dezgeg
       OPNA2608
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
index e328865f8bd0..67b5f1396c9b 100644
--- a/pkgs/by-name/si/simg2img/package.nix
+++ b/pkgs/by-name/si/simg2img/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      dezgeg
       arkivm
     ];
   };
diff --git a/pkgs/by-name/sn/sng/package.nix b/pkgs/by-name/sn/sng/package.nix
index 900941ded31d..aaf6a2d799cd 100644
--- a/pkgs/by-name/sn/sng/package.nix
+++ b/pkgs/by-name/sn/sng/package.nix
@@ -38,8 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
     license = lib.licenses.zlib;
     mainProgram = "sng";
-    maintainers = with lib.maintainers; [
-      dezgeg
+    maintainers = [
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/st/streamlink/package.nix b/pkgs/by-name/st/streamlink/package.nix
index e7e0432acab2..6f85a5427217 100644
--- a/pkgs/by-name/st/streamlink/package.nix
+++ b/pkgs/by-name/st/streamlink/package.nix
@@ -78,7 +78,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.bsd2;
     mainProgram = "streamlink";
     maintainers = with lib.maintainers; [
-      dezgeg
       zraexy
       DeeUnderscore
     ];
diff --git a/pkgs/by-name/tr/trinity/package.nix b/pkgs/by-name/tr/trinity/package.nix
index c9ebebd5ba34..fb21b1c18468 100644
--- a/pkgs/by-name/tr/trinity/package.nix
+++ b/pkgs/by-name/tr/trinity/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "trinity";
     homepage = "https://github.com/kernelslacker/trinity";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index dd0bb2b49497..567261f2521d 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]; # see https://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/tree/debian/copyright
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      dezgeg
       ajs124
     ];
   };
diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index ee6bf53c0c1d..dee823a50079 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Torture test suite for filesystems";
     homepage = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/";
     license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "xfstests-check";
   };
diff --git a/pkgs/by-name/yl/yle-dl/package.nix b/pkgs/by-name/yl/yle-dl/package.nix
index aa579c1ba014..77203ebaefeb 100644
--- a/pkgs/by-name/yl/yle-dl/package.nix
+++ b/pkgs/by-name/yl/yle-dl/package.nix
@@ -46,7 +46,7 @@ python3Packages.buildPythonApplication {
     homepage = "https://aajanki.github.io/yle-dl/";
     changelog = "https://github.com/aajanki/yle-dl/blob/${src.tag}/ChangeLog";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "yle-dl";
   };
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 78abd41049ac..9c3a6e05bc40 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -152,7 +152,6 @@ let
             description = "Boot loader for embedded systems";
             license = lib.licenses.gpl2Plus;
             maintainers = with lib.maintainers; [
-              dezgeg
               lopsided98
             ];
           }
diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
index 2307dc6a8b82..c550039bdd7b 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
@@ -29,7 +29,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Firmware for the Raspberry Pi board";
     homepage = "https://github.com/raspberrypi/firmware";
     license = lib.licenses.unfreeRedistributableFirmware; # See https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = [ ];
     # Hash mismatch on source, mystery.
     # Maybe due to https://github.com/NixOS/nix/issues/847
     broken = stdenvNoCC.hostPlatform.isDarwin;
diff --git a/pkgs/tools/graphics/rocket/default.nix b/pkgs/tools/graphics/rocket/default.nix
index f252870bc426..d3db5906f9b4 100644
--- a/pkgs/tools/graphics/rocket/default.nix
+++ b/pkgs/tools/graphics/rocket/default.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/rocket/rocket";
     license = lib.licenses.zlib;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.dezgeg ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 95d30e66077a..f8e00b0b6ba8 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -301,7 +301,7 @@ in
       linuxTools = import ../stdenv/linux/make-bootstrap-tools-cross.nix { system = "x86_64-linux"; };
       freebsdTools = import ../stdenv/freebsd/make-bootstrap-tools-cross.nix { system = "x86_64-linux"; };
       linuxMeta = {
-        maintainers = [ maintainers.dezgeg ];
+        maintainers = [ ];
       };
       freebsdMeta = {
         maintainers = [ maintainers.rhelmot ];
