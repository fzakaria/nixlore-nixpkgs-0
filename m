From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ebzzry
Date: Wed, 10 Dec 2025 15:11:23 +0000
Message-ID: <469618.patch.398d961498e0@nixpkgs.nixlore.dev>
In-Reply-To: <469618@nixpkgs.nixlore.dev>
References: <469618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469618/commits/398d961498e0565d28ee397eda34336d7417df77
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 6 ------
 pkgs/applications/networking/p2p/deluge/default.nix | 3 ---
 pkgs/by-name/de/deco/package.nix                    | 1 -
 pkgs/by-name/de/devilspie2/package.nix              | 1 -
 pkgs/by-name/em/emem/package.nix                    | 1 -
 pkgs/by-name/li/libtorrent-rakshasa/package.nix     | 1 -
 pkgs/by-name/li/linuxConsoleTools/package.nix       | 1 -
 pkgs/by-name/mi/minikube/package.nix                | 1 -
 pkgs/by-name/mo/moltengamepad/package.nix           | 1 -
 pkgs/by-name/pe/pell/package.nix                    | 1 -
 pkgs/by-name/pt/pt/package.nix                      | 1 -
 pkgs/by-name/qu/qutebrowser/package.nix             | 1 -
 pkgs/by-name/rt/rtorrent/package.nix                | 1 -
 pkgs/by-name/st/stumpish/package.nix                | 1 -
 pkgs/by-name/ti/tinyscheme/package.nix              | 1 -
 pkgs/by-name/tr/translate-shell/package.nix         | 1 -
 pkgs/by-name/tt/tthsum/package.nix                  | 1 -
 pkgs/by-name/us/usync/package.nix                   | 1 -
 pkgs/kde/gear/calligra/default.nix                  | 1 -
 pkgs/tools/backup/ugarit-manifest-maker/default.nix | 1 -
 pkgs/tools/backup/ugarit/default.nix                | 1 -
 pkgs/tools/cd-dvd/unetbootin/default.nix            | 1 -
 22 files changed, 29 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c26aac757ae0..a1a201e1f31e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7372,12 +7372,6 @@
     name = "Daniel Ebbert";
     keys = [ { fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7"; } ];
   };
-  ebzzry = {
-    email = "ebzzry@ebzzry.io";
-    github = "ebzzry";
-    githubId = 7875;
-    name = "Rommel Martinez";
-  };
   ecklf = {
     email = "ecklf@icloud.com";
     github = "ecklf";
diff --git a/pkgs/applications/networking/p2p/deluge/default.nix b/pkgs/applications/networking/p2p/deluge/default.nix
index 0dc03f005bc5..230a00485e44 100644
--- a/pkgs/applications/networking/p2p/deluge/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/default.nix
@@ -106,9 +106,6 @@ let
         description = "Torrent client";
         homepage = "https://deluge-torrent.org";
         license = lib.licenses.gpl3Plus;
-        maintainers = with lib.maintainers; [
-          ebzzry
-        ];
         platforms = lib.platforms.all;
       };
     };
diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
index 4c5d044bc734..cfbd4098333b 100644
--- a/pkgs/by-name/de/deco/package.nix
+++ b/pkgs/by-name/de/deco/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/vedatechnologiesinc/deco";
     description = "Simple root image setter";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "deco";
   };
diff --git a/pkgs/by-name/de/devilspie2/package.nix b/pkgs/by-name/de/devilspie2/package.nix
index 6e730ff79211..47716abab4c9 100644
--- a/pkgs/by-name/de/devilspie2/package.nix
+++ b/pkgs/by-name/de/devilspie2/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.nongnu.org/devilspie2/";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.linux;
     mainProgram = "devilspie2";
   };
diff --git a/pkgs/by-name/em/emem/package.nix b/pkgs/by-name/em/emem/package.nix
index f628f209a29d..064ecbbce211 100644
--- a/pkgs/by-name/em/emem/package.nix
+++ b/pkgs/by-name/em/emem/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     description = "Trivial Markdown to HTML converter";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.epl10;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "emem";
   };
diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
index c9dfc5b174c6..dddc08fcc361 100644
--- a/pkgs/by-name/li/libtorrent-rakshasa/package.nix
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/rakshasa/libtorrent";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      ebzzry
       codyopel
       thiagokokada
     ];
diff --git a/pkgs/by-name/li/linuxConsoleTools/package.nix b/pkgs/by-name/li/linuxConsoleTools/package.nix
index 65f6b9a63d29..4225105bc049 100644
--- a/pkgs/by-name/li/linuxConsoleTools/package.nix
+++ b/pkgs/by-name/li/linuxConsoleTools/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       pSub
-      ebzzry
     ];
 
     longDescription = ''
diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
index 35ba6f42aafb..ba903beadf7b 100644
--- a/pkgs/by-name/mi/minikube/package.nix
+++ b/pkgs/by-name/mi/minikube/package.nix
@@ -75,7 +75,6 @@ buildGoModule rec {
     mainProgram = "minikube";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      ebzzry
       vdemeester
       atkinschang
       Chili-Man
diff --git a/pkgs/by-name/mo/moltengamepad/package.nix b/pkgs/by-name/mo/moltengamepad/package.nix
index 7180699467eb..591845a5f111 100644
--- a/pkgs/by-name/mo/moltengamepad/package.nix
+++ b/pkgs/by-name/mo/moltengamepad/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation {
     description = "Flexible Linux input device translator, geared for gamepads";
     mainProgram = "moltengamepad";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.linux;
   };
 
diff --git a/pkgs/by-name/pe/pell/package.nix b/pkgs/by-name/pe/pell/package.nix
index 2a6531a90b10..81f1a8685ca1 100644
--- a/pkgs/by-name/pe/pell/package.nix
+++ b/pkgs/by-name/pe/pell/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/ebzzry/pell";
     description = "Simple host availability monitor";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "pell";
   };
diff --git a/pkgs/by-name/pt/pt/package.nix b/pkgs/by-name/pt/pt/package.nix
index 21fb9ee12ac4..b9e70ca9a935 100644
--- a/pkgs/by-name/pt/pt/package.nix
+++ b/pkgs/by-name/pt/pt/package.nix
@@ -16,7 +16,6 @@ bundlerApp {
     homepage = "http://www.github.com/raul/pt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      ebzzry
       manveru
       nicknovitski
     ];
diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index ee074b4be32d..e3fb61f4a77a 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -169,7 +169,6 @@ python3.pkgs.buildPythonApplication {
     platforms = if enableWideVine then [ "x86_64-linux" ] else qt6Packages.qtwebengine.meta.platforms;
     maintainers = with lib.maintainers; [
       rnhmjoj
-      ebzzry
       dotlambda
     ];
   };
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index d74c1298fb9d..cd0579c1bcc4 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "rtorrent";
     maintainers = with lib.maintainers; [
-      ebzzry
       codyopel
       thiagokokada
     ];
diff --git a/pkgs/by-name/st/stumpish/package.nix b/pkgs/by-name/st/stumpish/package.nix
index 09d1b906c146..a6ac190c07d1 100644
--- a/pkgs/by-name/st/stumpish/package.nix
+++ b/pkgs/by-name/st/stumpish/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/stumpwm/stumpwm-contrib";
     description = "STUMPwm Interactive SHell";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "stumpish";
   };
diff --git a/pkgs/by-name/ti/tinyscheme/package.nix b/pkgs/by-name/ti/tinyscheme/package.nix
index 56264b3cc651..f8404904fca0 100644
--- a/pkgs/by-name/ti/tinyscheme/package.nix
+++ b/pkgs/by-name/ti/tinyscheme/package.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation rec {
     changelog = "https://tinyscheme.sourceforge.net/CHANGES";
     license = lib.licenses.bsdOriginal;
     mainProgram = "tinyscheme";
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/tr/translate-shell/package.nix b/pkgs/by-name/tr/translate-shell/package.nix
index 36bb37c3b6a7..da0d93affa91 100644
--- a/pkgs/by-name/tr/translate-shell/package.nix
+++ b/pkgs/by-name/tr/translate-shell/package.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.soimort.org/translate-shell";
     description = "Command-line translator using Google Translate, Bing Translator, Yandex.Translate, and Apertium";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ ebzzry ];
     mainProgram = "trans";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/tt/tthsum/package.nix b/pkgs/by-name/tt/tthsum/package.nix
index 4e82a0f777fa..a4c5f47fbc74 100644
--- a/pkgs/by-name/tt/tthsum/package.nix
+++ b/pkgs/by-name/tt/tthsum/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://tthsum.devs.nu/";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "tthsum";
   };
diff --git a/pkgs/by-name/us/usync/package.nix b/pkgs/by-name/us/usync/package.nix
index 977941a39c70..64cddf861a1b 100644
--- a/pkgs/by-name/us/usync/package.nix
+++ b/pkgs/by-name/us/usync/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/ebzzry/usync";
     description = "Simple site-to-site synchronization tool";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
     mainProgram = "usync";
   };
diff --git a/pkgs/kde/gear/calligra/default.nix b/pkgs/kde/gear/calligra/default.nix
index 6cbdeb223aa4..4e816b99551e 100644
--- a/pkgs/kde/gear/calligra/default.nix
+++ b/pkgs/kde/gear/calligra/default.nix
@@ -62,7 +62,6 @@ mkKdeDerivation {
 
   meta = {
     maintainers = with lib.maintainers; [
-      ebzzry
       zraexy
       sigmasquadron
     ];
diff --git a/pkgs/tools/backup/ugarit-manifest-maker/default.nix b/pkgs/tools/backup/ugarit-manifest-maker/default.nix
index 9f8b1fc82199..963a400795d4 100644
--- a/pkgs/tools/backup/ugarit-manifest-maker/default.nix
+++ b/pkgs/tools/backup/ugarit-manifest-maker/default.nix
@@ -34,7 +34,6 @@ eggDerivation rec {
     description = "Tool for generating import manifests for Ugarit";
     mainProgram = "ugarit-manifest-maker";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/tools/backup/ugarit/default.nix b/pkgs/tools/backup/ugarit/default.nix
index 7ceec6eedea5..02ea3966d1b9 100644
--- a/pkgs/tools/backup/ugarit/default.nix
+++ b/pkgs/tools/backup/ugarit/default.nix
@@ -43,7 +43,6 @@ eggDerivation rec {
     homepage = "https://www.kitten-technologies.co.uk/project/ugarit/";
     description = "Backup/archival system based around content-addressible storage";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.ebzzry ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
index cfcda5d5350a..c51e3b8a9df0 100644
--- a/pkgs/tools/cd-dvd/unetbootin/default.nix
+++ b/pkgs/tools/cd-dvd/unetbootin/default.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation rec {
     description = "Tool to create bootable live USB drives from ISO images";
     homepage = "https://unetbootin.github.io/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ebzzry ];
     platforms = lib.platforms.linux;
     mainProgram = "unetbootin";
   };
