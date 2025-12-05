From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop sander
Date: Fri, 05 Dec 2025 18:13:33 +0000
Message-ID: <468189.patch.0cf1b1c51800@nixpkgs.nixlore.dev>
In-Reply-To: <468189@nixpkgs.nixlore.dev>
References: <468189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468189/commits/0cf1b1c51800e17d4edc65638f6e9fdbc2649657
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since at least 2024. Was removed as commmiter for inactivity a
while ago. No reaction to maintainer pings for quite some time.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/applications/emulators/zsnes/default.nix               | 1 -
 pkgs/applications/virtualization/virtualbox/default.nix     | 1 -
 pkgs/applications/virtualization/virtualbox/extpack.nix     | 1 -
 .../virtualbox/guest-additions-iso/default.nix              | 1 -
 .../virtualization/virtualbox/guest-additions/default.nix   | 1 -
 pkgs/by-name/ar/arj/package.nix                             | 1 -
 pkgs/by-name/da/daemon/package.nix                          | 1 -
 pkgs/by-name/db/dbus_java/package.nix                       | 1 -
 pkgs/by-name/di/DisnixWebService/package.nix                | 1 -
 pkgs/by-name/di/disnixos/package.nix                        | 1 -
 pkgs/by-name/ec/ecwolf/package.nix                          | 1 -
 pkgs/by-name/ed/eduke32/package.nix                         | 1 -
 pkgs/by-name/ei/eigen/package.nix                           | 1 -
 pkgs/by-name/ei/eigen2/package.nix                          | 1 -
 pkgs/by-name/ei/eigen_3_4_0/package.nix                     | 1 -
 pkgs/by-name/ej/ejabberd/package.nix                        | 1 -
 pkgs/by-name/fr/freetts/package.nix                         | 1 -
 pkgs/by-name/fs/fsuae-launcher/package.nix                  | 3 ---
 pkgs/by-name/ge/geoipjava/package.nix                       | 1 -
 pkgs/by-name/jb/jboss/package.nix                           | 1 -
 pkgs/by-name/kr/krusader/package.nix                        | 1 -
 pkgs/by-name/lh/lha/package.nix                             | 1 -
 pkgs/by-name/lh/lhasa/package.nix                           | 1 -
 pkgs/by-name/li/libmatthew_java/package.nix                 | 1 -
 pkgs/by-name/li/libresample/package.nix                     | 1 -
 pkgs/by-name/li/libssh/package.nix                          | 1 -
 pkgs/by-name/mc/mc/package.nix                              | 1 -
 pkgs/by-name/mu/mupen64plus/package.nix                     | 1 -
 pkgs/by-name/ne/netbeans/package.nix                        | 1 -
 pkgs/by-name/op/opencbm/package.nix                         | 1 -
 pkgs/by-name/pn/pngout/package.nix                          | 1 -
 pkgs/by-name/ro/rott/package.nix                            | 1 -
 pkgs/by-name/vi/vice/package.nix                            | 1 -
 pkgs/by-name/xp/xplanet/package.nix                         | 1 -
 pkgs/development/python-modules/pyqt/5.x.nix                | 1 -
 pkgs/development/python-modules/pyqt/sip.nix                | 1 -
 pkgs/development/python-modules/sip/4.x.nix                 | 1 -
 pkgs/servers/felix/default.nix                              | 1 -
 pkgs/tools/compression/kzipmix/default.nix                  | 1 -
 pkgs/tools/compression/xz/default.nix                       | 1 -
 pkgs/tools/package-management/disnix/default.nix            | 1 -
 pkgs/tools/package-management/disnix/dysnomia/default.nix   | 1 -
 43 files changed, 50 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 42e971f91080..b108432fc24a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23163,12 +23163,6 @@
     github = "SandaruKasa";
     githubId = 50824690;
   };
-  sander = {
-    email = "s.vanderburg@tudelft.nl";
-    github = "svanderburg";
-    githubId = 1153271;
-    name = "Sander van der Burg";
-  };
   sandptel = {
     email = "sandppatel15@gmail.com";
     github = "sandptel";
diff --git a/pkgs/applications/emulators/zsnes/default.nix b/pkgs/applications/emulators/zsnes/default.nix
index 718ce9e37128..bf0a810f4866 100644
--- a/pkgs/applications/emulators/zsnes/default.nix
+++ b/pkgs/applications/emulators/zsnes/default.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation {
   meta = {
     description = "Super Nintendo Entertainment System Emulator";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.sander ];
     homepage = "https://www.zsnes.com";
     platforms = [
       "i686-linux"
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 3694ae88d1e5..108a7f3de00e 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -419,7 +419,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     homepage = "https://www.virtualbox.org/";
     maintainers = with lib.maintainers; [
-      sander
       friedrichaltheide
       blitz
     ];
diff --git a/pkgs/applications/virtualization/virtualbox/extpack.nix b/pkgs/applications/virtualization/virtualbox/extpack.nix
index cb3a6cea45db..92d6f7e3366b 100644
--- a/pkgs/applications/virtualization/virtualbox/extpack.nix
+++ b/pkgs/applications/virtualization/virtualbox/extpack.nix
@@ -24,7 +24,6 @@ fetchurl rec {
     license = licenses.virtualbox-puel;
     homepage = "https://www.virtualbox.org/";
     maintainers = with maintainers; [
-      sander
       friedrichaltheide
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
index 61862a140ae3..5b4f4e4263bb 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
@@ -14,7 +14,6 @@ fetchurl {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl2;
     maintainers = [
-      lib.maintainers.sander
       lib.maintainers.friedrichaltheide
     ];
     platforms = [
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 3f9c665fd945..94c4da5f53ef 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -171,7 +171,6 @@ stdenv.mkDerivation {
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     license = lib.licenses.gpl3Only;
     maintainers = [
-      lib.maintainers.sander
       lib.maintainers.friedrichaltheide
     ];
     platforms = [
diff --git a/pkgs/by-name/ar/arj/package.nix b/pkgs/by-name/ar/arj/package.nix
index e094a87cd245..b3184062ad49 100644
--- a/pkgs/by-name/ar/arj/package.nix
+++ b/pkgs/by-name/ar/arj/package.nix
@@ -61,7 +61,6 @@ gccStdenv.mkDerivation (finalAttrs: {
       provided by ARJ Software, Inc.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/da/daemon/package.nix b/pkgs/by-name/da/daemon/package.nix
index 3a323e12f277..2840541254dd 100644
--- a/pkgs/by-name/da/daemon/package.nix
+++ b/pkgs/by-name/da/daemon/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
       Java).
     '';
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.sander ];
     platforms = platforms.unix;
     mainProgram = "daemon";
   };
diff --git a/pkgs/by-name/db/dbus_java/package.nix b/pkgs/by-name/db/dbus_java/package.nix
index ab2e92aa21be..6f0ebbb4cae4 100644
--- a/pkgs/by-name/db/dbus_java/package.nix
+++ b/pkgs/by-name/db/dbus_java/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     platforms = platforms.linux;
-    maintainers = [ maintainers.sander ];
     license = licenses.afl21;
   };
 }
diff --git a/pkgs/by-name/di/DisnixWebService/package.nix b/pkgs/by-name/di/DisnixWebService/package.nix
index 1a3c64f652c4..447b18f5281c 100644
--- a/pkgs/by-name/di/DisnixWebService/package.nix
+++ b/pkgs/by-name/di/DisnixWebService/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/svanderburg/DisnixWebService";
     changelog = "https://github.com/svanderburg/DisnixWebService/blob/${finalAttrs.src.rev}/NEWS.txt";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/di/disnixos/package.nix b/pkgs/by-name/di/disnixos/package.nix
index 23efd2ecf659..9ee10e1fb339 100644
--- a/pkgs/by-name/di/disnixos/package.nix
+++ b/pkgs/by-name/di/disnixos/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Provides complementary NixOS infrastructure deployment to Disnix";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index 1d899af79e91..4e285835d68c 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -112,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
       jayman2000
-      sander
     ];
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index ad77a3b26da2..bcd8c9340546 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -184,7 +184,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ gpl2Plus ];
     maintainers = with lib.maintainers; [
       qubitnano
-      sander
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ei/eigen/package.nix b/pkgs/by-name/ei/eigen/package.nix
index 430b27f5be96..c127636f24c3 100644
--- a/pkgs/by-name/ei/eigen/package.nix
+++ b/pkgs/by-name/ei/eigen/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C++ template library for linear algebra: vectors, matrices, and related algorithms";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
-      sander
       raskin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ei/eigen2/package.nix b/pkgs/by-name/ei/eigen2/package.nix
index 961879811827..3a00c45c4331 100644
--- a/pkgs/by-name/ei/eigen2/package.nix
+++ b/pkgs/by-name/ei/eigen2/package.nix
@@ -27,7 +27,6 @@ stdenv.mkDerivation rec {
     description = "C++ template library for linear algebra: vectors, matrices, and related algorithms";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [
-      sander
       raskin
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/ei/eigen_3_4_0/package.nix b/pkgs/by-name/ei/eigen_3_4_0/package.nix
index 735a83b93cf7..fd3812c126d8 100644
--- a/pkgs/by-name/ei/eigen_3_4_0/package.nix
+++ b/pkgs/by-name/ei/eigen_3_4_0/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
     description = "C++ template library for linear algebra: vectors, matrices, and related algorithms";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [
-      sander
       raskin
       pbsds
     ];
diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index bd2108bac3cb..7114fe139570 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -221,7 +221,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.ejabberd.im";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      sander
       chuangzhu
       toastal
     ];
diff --git a/pkgs/by-name/fr/freetts/package.nix b/pkgs/by-name/fr/freetts/package.nix
index 3d7c810ad7ab..5e644b86d33a 100644
--- a/pkgs/by-name/fr/freetts/package.nix
+++ b/pkgs/by-name/fr/freetts/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://freetts.sourceforge.net";
     license = lib.licenses.bsdOriginal;
-    maintainers = with lib.maintainers; [ sander ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # jsapi.jar is bundled in a self-extracting shell-script
diff --git a/pkgs/by-name/fs/fsuae-launcher/package.nix b/pkgs/by-name/fs/fsuae-launcher/package.nix
index 7e756e0bc240..016638cee84e 100644
--- a/pkgs/by-name/fs/fsuae-launcher/package.nix
+++ b/pkgs/by-name/fs/fsuae-launcher/package.nix
@@ -56,9 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Graphical front-end for the FS-UAE emulator";
     license = lib.licenses.gpl2Plus;
     mainProgram = "fs-uae-launcher";
-    maintainers = with lib.maintainers; [
-      sander
-    ];
     platforms = with lib.systems.inspect; patternLogicalAnd patterns.isx86 patterns.isLinux;
   };
 })
diff --git a/pkgs/by-name/ge/geoipjava/package.nix b/pkgs/by-name/ge/geoipjava/package.nix
index 63759827a4f5..bff080287adc 100644
--- a/pkgs/by-name/ge/geoipjava/package.nix
+++ b/pkgs/by-name/ge/geoipjava/package.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "GeoIP Java API";
     license = lib.licenses.lgpl21Plus;
-    maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/jb/jboss/package.nix b/pkgs/by-name/jb/jboss/package.nix
index bb51b2737537..7da5e8edaeb9 100644
--- a/pkgs/by-name/jb/jboss/package.nix
+++ b/pkgs/by-name/jb/jboss/package.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
     description = "Open Source J2EE application server";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.lgpl21;
-    maintainers = [ maintainers.sander ];
     platforms = platforms.unix;
     knownVulnerabilities = [
       "CVE-2015-7501: remote code execution in apache-commons-collections: InvokerTransformer during deserialisation"
diff --git a/pkgs/by-name/kr/krusader/package.nix b/pkgs/by-name/kr/krusader/package.nix
index a7fe7112ad47..e4c982772ade 100644
--- a/pkgs/by-name/kr/krusader/package.nix
+++ b/pkgs/by-name/kr/krusader/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.krusader.org";
     description = "Norton/Total Commander clone for KDE";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ sander ];
     mainProgram = "krusader";
   };
 }
diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
index 9d8903980d91..9fea6e1beefe 100644
--- a/pkgs/by-name/lh/lha/package.nix
+++ b/pkgs/by-name/lh/lha/package.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/jca02266/lha";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      sander
       momeemt
     ];
     # Some of the original LHa code has been rewritten and the current author
diff --git a/pkgs/by-name/lh/lhasa/package.nix b/pkgs/by-name/lh/lhasa/package.nix
index 418c2cb35c39..6f36ddacc154 100644
--- a/pkgs/by-name/lh/lhasa/package.nix
+++ b/pkgs/by-name/lh/lhasa/package.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.isc;
     homepage = "http://fragglet.github.io/lhasa";
-    maintainers = [ maintainers.sander ];
     mainProgram = "lha";
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/li/libmatthew_java/package.nix b/pkgs/by-name/li/libmatthew_java/package.nix
index 83d7fdc2ea26..bef6d89380de 100644
--- a/pkgs/by-name/li/libmatthew_java/package.nix
+++ b/pkgs/by-name/li/libmatthew_java/package.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     platforms = platforms.linux;
-    maintainers = [ maintainers.sander ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/by-name/li/libresample/package.nix b/pkgs/by-name/li/libresample/package.nix
index aa2b60d84175..996d89a7dc71 100644
--- a/pkgs/by-name/li/libresample/package.nix
+++ b/pkgs/by-name/li/libresample/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     platforms = lib.platforms.all;
     maintainers = [
-      lib.maintainers.sander
       lib.maintainers.emily
     ];
     mainProgram = "resample-sndfile";
diff --git a/pkgs/by-name/li/libssh/package.nix b/pkgs/by-name/li/libssh/package.nix
index 99b19b71e871..e479c07add62 100644
--- a/pkgs/by-name/li/libssh/package.nix
+++ b/pkgs/by-name/li/libssh/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation rec {
     description = "SSH client library";
     homepage = "https://libssh.org";
     license = licenses.lgpl2Plus;
-    maintainers = with maintainers; [ sander ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
index e5eb3720e42a..c7bb9ae0bbbf 100644
--- a/pkgs/by-name/mc/mc/package.nix
+++ b/pkgs/by-name/mc/mc/package.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation rec {
     downloadPage = "https://ftp.osuosl.org/pub/midnightcommander/";
     homepage = "https://midnight-commander.org";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ sander ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "mc";
   };
diff --git a/pkgs/by-name/mu/mupen64plus/package.nix b/pkgs/by-name/mu/mupen64plus/package.nix
index 9b9230e0ec06..ccd246008c42 100644
--- a/pkgs/by-name/mu/mupen64plus/package.nix
+++ b/pkgs/by-name/mu/mupen64plus/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     description = "Nintendo 64 Emulator";
     license = licenses.gpl2Plus;
     homepage = "http://www.mupen64plus.org/";
-    maintainers = [ maintainers.sander ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "mupen64plus";
   };
diff --git a/pkgs/by-name/ne/netbeans/package.nix b/pkgs/by-name/ne/netbeans/package.nix
index 0f5e372d1efb..1cc2d865d137 100644
--- a/pkgs/by-name/ne/netbeans/package.nix
+++ b/pkgs/by-name/ne/netbeans/package.nix
@@ -91,7 +91,6 @@ stdenv.mkDerivation {
       binaryNativeCode
     ];
     maintainers = with lib.maintainers; [
-      sander
       rszibele
       kashw2
     ];
diff --git a/pkgs/by-name/op/opencbm/package.nix b/pkgs/by-name/op/opencbm/package.nix
index 31986058429a..200e80f5d9ca 100644
--- a/pkgs/by-name/op/opencbm/package.nix
+++ b/pkgs/by-name/op/opencbm/package.nix
@@ -51,6 +51,5 @@ stdenv.mkDerivation rec {
     homepage = "https://spiro.trikaliotis.net/opencbm";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = [ maintainers.sander ];
   };
 }
diff --git a/pkgs/by-name/pn/pngout/package.nix b/pkgs/by-name/pn/pngout/package.nix
index 608b9bc1ae9f..c257ea350a83 100644
--- a/pkgs/by-name/pn/pngout/package.nix
+++ b/pkgs/by-name/pn/pngout/package.nix
@@ -73,7 +73,6 @@ stdenv.mkDerivation {
     license = lib.licenses.unfreeRedistributable;
     homepage = "http://advsys.net/ken/utils.htm";
     platforms = lib.attrNames platforms;
-    maintainers = [ lib.maintainers.sander ];
     mainProgram = "pngout";
   };
 }
diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
index 51395b5e1600..7eeef91b2f76 100644
--- a/pkgs/by-name/ro/rott/package.nix
+++ b/pkgs/by-name/ro/rott/package.nix
@@ -75,7 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "rott";
     homepage = "https://icculus.org/rott/";
     license = with lib.licenses; [ gpl2Plus ] ++ lib.optional withSharewareData unfreeRedistributable;
-    maintainers = with lib.maintainers; [ sander ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/vi/vice/package.nix b/pkgs/by-name/vi/vice/package.nix
index d4f68c8569d4..1276c1287b94 100644
--- a/pkgs/by-name/vi/vice/package.nix
+++ b/pkgs/by-name/vi/vice/package.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation rec {
     description = "Emulators for a variety of 8-bit Commodore computers";
     homepage = "https://vice-emu.sourceforge.io/";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/xp/xplanet/package.nix b/pkgs/by-name/xp/xplanet/package.nix
index e5a29cb81241..18a1b5bc9e2d 100644
--- a/pkgs/by-name/xp/xplanet/package.nix
+++ b/pkgs/by-name/xp/xplanet/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = with maintainers; [
       lassulus
-      sander
     ];
     platforms = platforms.all;
   };
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index f69ff5edafd0..36dbe9065b92 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -203,6 +203,5 @@ buildPythonPackage rec {
     homepage = "https://riverbankcomputing.com/";
     license = licenses.gpl3Only;
     inherit (mesa.meta) platforms;
-    maintainers = with maintainers; [ sander ];
   };
 }
diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
index a9e1a0644adf..abb3f7e84387 100644
--- a/pkgs/development/python-modules/pyqt/sip.nix
+++ b/pkgs/development/python-modules/pyqt/sip.nix
@@ -26,6 +26,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/Python-SIP/sip";
     license = licenses.gpl3Only;
     inherit (mesa.meta) platforms;
-    maintainers = with maintainers; [ sander ];
   };
 }
diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
index 8420f3a3a6f4..b54a0d035259 100644
--- a/pkgs/development/python-modules/sip/4.x.nix
+++ b/pkgs/development/python-modules/sip/4.x.nix
@@ -64,7 +64,6 @@ buildPythonPackage rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
       lovek323
-      sander
     ];
     platforms = platforms.all;
   };
diff --git a/pkgs/servers/felix/default.nix b/pkgs/servers/felix/default.nix
index 186b97d710e8..9ea571dc219a 100644
--- a/pkgs/servers/felix/default.nix
+++ b/pkgs/servers/felix/default.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
     homepage = "https://felix.apache.org";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.asl20;
-    maintainers = [ maintainers.sander ];
     mainProgram = "felix.jar";
   };
 }
diff --git a/pkgs/tools/compression/kzipmix/default.nix b/pkgs/tools/compression/kzipmix/default.nix
index a039143821e1..dd3eb8a0baa3 100644
--- a/pkgs/tools/compression/kzipmix/default.nix
+++ b/pkgs/tools/compression/kzipmix/default.nix
@@ -26,6 +26,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     homepage = "http://advsys.net/ken/utils.htm";
-    maintainers = [ maintainers.sander ];
   };
 }
diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
index f7c98d2f2cdd..2668c1693292 100644
--- a/pkgs/tools/compression/xz/default.nix
+++ b/pkgs/tools/compression/xz/default.nix
@@ -98,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
       lgpl21Plus
     ];
-    maintainers = with maintainers; [ sander ];
     platforms = platforms.all;
     pkgConfigModules = [ "liblzma" ];
   };
diff --git a/pkgs/tools/package-management/disnix/default.nix b/pkgs/tools/package-management/disnix/default.nix
index 21d6dc440ac1..c5a268c7f1fa 100644
--- a/pkgs/tools/package-management/disnix/default.nix
+++ b/pkgs/tools/package-management/disnix/default.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
     description = "Nix-based distributed service deployment tool";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
-      sander
       tomberek
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/tools/package-management/disnix/dysnomia/default.nix b/pkgs/tools/package-management/disnix/dysnomia/default.nix
index a4c4f40b99d3..059a7246b63d 100644
--- a/pkgs/tools/package-management/disnix/dysnomia/default.nix
+++ b/pkgs/tools/package-management/disnix/dysnomia/default.nix
@@ -103,7 +103,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Automated deployment of mutable components and services for Disnix";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.unix;
   };
 }
