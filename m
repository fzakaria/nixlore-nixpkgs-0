From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] various: set meta.homepage where absent
Date: Sun, 23 Nov 2025 23:18:59 +0000
Message-ID: <464410.patch.fa445aee4633@nixpkgs.nixlore.dev>
In-Reply-To: <464410@nixpkgs.nixlore.dev>
References: <464410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464410/commits/fa445aee46335d660de64bc2b77fb58b0efc6fe3
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_90secondportraits/package.nix   | 2 +-
 pkgs/by-name/aa/aalib/package.nix                | 1 +
 pkgs/by-name/ai/aitrack/package.nix              | 1 +
 pkgs/by-name/al/alkimia/package.nix              | 1 +
 pkgs/by-name/al/altermime/package.nix            | 2 +-
 pkgs/by-name/ar/archivemount/package.nix         | 1 +
 pkgs/by-name/ar/argpp/package.nix                | 1 +
 pkgs/by-name/ar/arj/package.nix                  | 1 +
 pkgs/by-name/as/asterisk-module-sccp/package.nix | 1 +
 pkgs/by-name/at/atop/package.nix                 | 1 +
 pkgs/by-name/ba/bacnet-stack/package.nix         | 1 +
 pkgs/by-name/ba/badvpn/package.nix               | 1 +
 pkgs/by-name/ba/ballerina/package.nix            | 1 +
 pkgs/by-name/bi/biosdevname/package.nix          | 1 +
 pkgs/by-name/bl/blobfuse/package.nix             | 1 +
 pkgs/by-name/bo/boxed-cpp/package.nix            | 1 +
 pkgs/by-name/co/cogl/package.nix                 | 1 +
 pkgs/by-name/cr/crystal2nix/package.nix          | 1 +
 pkgs/by-name/de/delly/package.nix                | 1 +
 pkgs/by-name/ds/dssi/package.nix                 | 1 +
 pkgs/by-name/fi/file-rename/package.nix          | 1 +
 pkgs/by-name/sw/sway-assign-cgroups/package.nix  | 1 +
 pkgs/by-name/xa/Xaw3d/package.nix                | 1 +
 23 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index d66541a0ebfa..15115157c40f 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
       x11
       mit
     ];
-    downloadPage = "http://tangramgames.dk/games/90secondportraits";
+    homepage = "http://tangramgames.dk/games/90secondportraits";
   };
 
 }
diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index 2dc9439397a8..6966ae79e2cf 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "ASCII art graphics library";
+    homepage = "https://aa-project.sourceforge.net/aalib/";
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl2;
   };
diff --git a/pkgs/by-name/ai/aitrack/package.nix b/pkgs/by-name/ai/aitrack/package.nix
index 75543c9ffa9f..3369a52b7790 100644
--- a/pkgs/by-name/ai/aitrack/package.nix
+++ b/pkgs/by-name/ai/aitrack/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "6DoF Head tracking software";
+    homepage = "https://github.com/mdk97/aitrack-linux";
     mainProgram = "aitrack";
     maintainers = with maintainers; [ ck3d ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/al/alkimia/package.nix b/pkgs/by-name/al/alkimia/package.nix
index 6fff009eac5d..05ce294b85cf 100644
--- a/pkgs/by-name/al/alkimia/package.nix
+++ b/pkgs/by-name/al/alkimia/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Library used by KDE finance applications";
+    homepage = "https://invent.kde.org/office/alkimia";
     mainProgram = "onlinequoteseditor5";
     longDescription = ''
       Alkimia is the infrastructure for common storage and business
diff --git a/pkgs/by-name/al/altermime/package.nix b/pkgs/by-name/al/altermime/package.nix
index c00cae2e35f6..b090f5c4cf1f 100644
--- a/pkgs/by-name/al/altermime/package.nix
+++ b/pkgs/by-name/al/altermime/package.nix
@@ -33,7 +33,7 @@ gccStdenv.mkDerivation rec {
     maintainers = [ maintainers.raskin ];
     platforms = platforms.all;
     license.fullName = "alterMIME LICENSE";
-    downloadPage = "https://pldaniels.com/altermime/";
+    homepage = "https://pldaniels.com/altermime/";
     mainProgram = "altermime";
   };
 }
diff --git a/pkgs/by-name/ar/archivemount/package.nix b/pkgs/by-name/ar/archivemount/package.nix
index 3fe2ccec0c89..c059b9676132 100644
--- a/pkgs/by-name/ar/archivemount/package.nix
+++ b/pkgs/by-name/ar/archivemount/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Gateway between FUSE and libarchive: allows mounting of cpio, .tar.gz, .tar.bz2 archives";
+    homepage = "https://git.sr.ht/~nabijaczleweli/archivemount-ng";
     changelog = "https://git.sr.ht/~nabijaczleweli/archivemount-ng/refs/${finalAttrs.version}";
     mainProgram = "archivemount";
     license = [
diff --git a/pkgs/by-name/ar/argpp/package.nix b/pkgs/by-name/ar/argpp/package.nix
index 131a31a75a89..d53a9e7ea892 100644
--- a/pkgs/by-name/ar/argpp/package.nix
+++ b/pkgs/by-name/ar/argpp/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Argument Parser for C++";
+    homepage = "https://github.com/Grumbel/argpp";
     maintainers = [ lib.maintainers.SchweGELBin ];
     platforms = lib.platforms.linux;
     license = lib.licenses.free;
diff --git a/pkgs/by-name/ar/arj/package.nix b/pkgs/by-name/ar/arj/package.nix
index e094a87cd245..fade486842de 100644
--- a/pkgs/by-name/ar/arj/package.nix
+++ b/pkgs/by-name/ar/arj/package.nix
@@ -60,6 +60,7 @@ gccStdenv.mkDerivation (finalAttrs: {
       compatibility and retain the feature set of the original ARJ archiver as
       provided by ARJ Software, Inc.
     '';
+    homepage = "https://arj.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/as/asterisk-module-sccp/package.nix b/pkgs/by-name/as/asterisk-module-sccp/package.nix
index 3c99f0030cc5..32952fc436b2 100644
--- a/pkgs/by-name/as/asterisk-module-sccp/package.nix
+++ b/pkgs/by-name/as/asterisk-module-sccp/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Replacement for the SCCP channel driver in Asterisk";
+    homepage = "https://github.com/chan-sccp/chan-sccp";
     license = lib.licenses.gpl1Only;
     maintainers = with lib.maintainers; [ das_j ];
     # https://github.com/chan-sccp/chan-sccp/issues/609
diff --git a/pkgs/by-name/at/atop/package.nix b/pkgs/by-name/at/atop/package.nix
index f06e8ee3f605..9871fc81f416 100644
--- a/pkgs/by-name/at/atop/package.nix
+++ b/pkgs/by-name/at/atop/package.nix
@@ -105,6 +105,7 @@ stdenv.mkDerivation rec {
       memory growth, disk utilization, priority, username, state, and exit code.
     '';
     license = licenses.gpl2Plus;
+    homepage = "http://atoptool.nl";
     downloadPage = "http://atoptool.nl/downloadatop.php";
   };
 }
diff --git a/pkgs/by-name/ba/bacnet-stack/package.nix b/pkgs/by-name/ba/bacnet-stack/package.nix
index f3f0f14366ae..e2345dfe4c9f 100644
--- a/pkgs/by-name/ba/bacnet-stack/package.nix
+++ b/pkgs/by-name/ba/bacnet-stack/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "BACnet open source protocol stack for embedded systems, Linux, and Windows";
+    homepage = "https://github.com/bacnet-stack/bacnet-stack";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ WhittlesJr ];
diff --git a/pkgs/by-name/ba/badvpn/package.nix b/pkgs/by-name/ba/badvpn/package.nix
index 887eb08e4be6..8bcfc7b4197d 100644
--- a/pkgs/by-name/ba/badvpn/package.nix
+++ b/pkgs/by-name/ba/badvpn/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Set of network-related (mostly VPN-related) tools";
+    homepage = "https://github.com/ambrop72/badvpn";
     license = licenses.bsd3;
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/ba/ballerina/package.nix b/pkgs/by-name/ba/ballerina/package.nix
index e0c32c309296..7216f21954c6 100644
--- a/pkgs/by-name/ba/ballerina/package.nix
+++ b/pkgs/by-name/ba/ballerina/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     description = "Open-source programming language for the cloud";
+    homepage = "https://ballerina.io";
     mainProgram = "bal";
     license = licenses.asl20;
     platforms = openjdk.meta.platforms;
diff --git a/pkgs/by-name/bi/biosdevname/package.nix b/pkgs/by-name/bi/biosdevname/package.nix
index c1085956f00b..e3b286584d35 100644
--- a/pkgs/by-name/bi/biosdevname/package.nix
+++ b/pkgs/by-name/bi/biosdevname/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Udev helper for naming devices per BIOS names";
+    homepage = "https://github.com/dell/biosdevname";
     license = licenses.gpl2Only;
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/bl/blobfuse/package.nix b/pkgs/by-name/bl/blobfuse/package.nix
index 73275675c8ad..4e3400ae52ff 100644
--- a/pkgs/by-name/bl/blobfuse/package.nix
+++ b/pkgs/by-name/bl/blobfuse/package.nix
@@ -36,6 +36,7 @@ buildGoModule {
 
   meta = with lib; {
     description = "Mount an Azure Blob storage as filesystem through FUSE";
+    homepage = "https://github.com/Azure/azure-storage-fuse";
     license = licenses.mit;
     maintainers = with maintainers; [ jbgi ];
     platforms = platforms.linux;
diff --git a/pkgs/by-name/bo/boxed-cpp/package.nix b/pkgs/by-name/bo/boxed-cpp/package.nix
index a6ba4a21e10f..2fb5a47da559 100644
--- a/pkgs/by-name/bo/boxed-cpp/package.nix
+++ b/pkgs/by-name/bo/boxed-cpp/package.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation (final: {
 
   meta = with lib; {
     description = "Boxing primitive types in C++";
+    homepage = "https://github.com/contour-terminal/boxed-cpp";
     license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = [ maintainers.moni ];
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
index 5b944683a0a6..ec1ff050e9ad 100644
--- a/pkgs/by-name/co/cogl/package.nix
+++ b/pkgs/by-name/co/cogl/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Small open source library for using 3D graphics hardware for rendering";
+    homepage = "https://gitlab.gnome.org/Archive/cogl";
     maintainers = with maintainers; [ lovek323 ];
 
     longDescription = ''
diff --git a/pkgs/by-name/cr/crystal2nix/package.nix b/pkgs/by-name/cr/crystal2nix/package.nix
index a9377b9e6cf9..a07048d5fad4 100644
--- a/pkgs/by-name/cr/crystal2nix/package.nix
+++ b/pkgs/by-name/cr/crystal2nix/package.nix
@@ -37,6 +37,7 @@ crystal.buildCrystalPackage rec {
 
   meta = with lib; {
     description = "Utility to convert Crystal's shard.lock files to a Nix file";
+    homepage = "https://github.com/nix-community/crystal2nix";
     mainProgram = "crystal2nix";
     license = licenses.mit;
     maintainers = with maintainers; [
diff --git a/pkgs/by-name/de/delly/package.nix b/pkgs/by-name/de/delly/package.nix
index 5f07377b9171..a7afc1c1aba7 100644
--- a/pkgs/by-name/de/delly/package.nix
+++ b/pkgs/by-name/de/delly/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Structural variant caller for mapped DNA sequenced data";
+    homepage = "https://github.com/dellytools/delly";
     mainProgram = "delly";
     license = licenses.bsd3;
     maintainers = with maintainers; [ scalavision ];
diff --git a/pkgs/by-name/ds/dssi/package.nix b/pkgs/by-name/ds/dssi/package.nix
index 0e56190f1ac1..06d76012e85c 100644
--- a/pkgs/by-name/ds/dssi/package.nix
+++ b/pkgs/by-name/ds/dssi/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Plugin SDK for virtual instruments";
+    homepage = "https://sourceforge.net/projects/dssi";
     maintainers = with maintainers; [
       raskin
     ];
diff --git a/pkgs/by-name/fi/file-rename/package.nix b/pkgs/by-name/fi/file-rename/package.nix
index 8e37bb454ba1..f9f13bc0685d 100644
--- a/pkgs/by-name/fi/file-rename/package.nix
+++ b/pkgs/by-name/fi/file-rename/package.nix
@@ -30,6 +30,7 @@ perlPackages.buildPerlPackage {
 
   meta = with lib; {
     description = "Perl extension for renaming multiple files";
+    homepage = "https://metacpan.org/pod/File::Rename";
     license = licenses.artistic1;
     maintainers = with maintainers; [ peterhoeg ];
     mainProgram = "rename";
diff --git a/pkgs/by-name/sw/sway-assign-cgroups/package.nix b/pkgs/by-name/sw/sway-assign-cgroups/package.nix
index 31479315cd0d..822317de1730 100644
--- a/pkgs/by-name/sw/sway-assign-cgroups/package.nix
+++ b/pkgs/by-name/sw/sway-assign-cgroups/package.nix
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Place GUI applications into systemd scopes for systemd-oomd compatibility";
     mainProgram = "assign-cgroups.py";
+    homepage = "https://github.com/alebastr/sway-systemd";
     longDescription = ''
       Automatically assign a dedicated systemd scope to the GUI applications
       launched in the same cgroup as the compositor. This could be helpful for
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index 76b8eb880614..a156c8ba67d4 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "3D widget set based on the Athena Widget set";
+    homepage = "https://gitlab.freedesktop.org/xorg/lib/libxaw3d";
     platforms = lib.platforms.unix;
     license = licenses.mit;
   };
