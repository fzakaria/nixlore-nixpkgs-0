From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop relrod
Date: Wed, 21 Oct 2026 23:49:58 +0000
Message-ID: <577115.patch.b6cc69642ade@nixpkgs.nixlore.dev>
In-Reply-To: <577115@nixpkgs.nixlore.dev>
References: <577115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577115/commits/b6cc69642adee973317f3a276171e0c694609c84
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2019, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/by-name/eb/eb-garamond/package.nix            | 1 -
 pkgs/by-name/fl/fldigi/package.nix                 | 4 +---
 pkgs/by-name/ha/hamlib_3/package.nix               | 2 +-
 pkgs/by-name/ha/hamlib_4/package.nix               | 5 +----
 pkgs/by-name/ht/htop/package.nix                   | 1 -
 pkgs/by-name/mi/minimodem/package.nix              | 2 +-
 pkgs/by-name/mo/monitoring-plugins/package.nix     | 5 +----
 pkgs/by-name/na/nagios/package.nix                 | 1 -
 pkgs/by-name/po/poly/package.nix                   | 2 +-
 pkgs/by-name/sc/screenfetch/package.nix            | 2 +-
 pkgs/by-name/so/source-code-pro/package.nix        | 5 +----
 pkgs/development/python-modules/httpie/default.nix | 5 +----
 13 files changed, 9 insertions(+), 32 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d4e4ca3aa64c..0ed9f5cc965f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24914,12 +24914,6 @@
       { fingerprint = "66A8 1706 2227 9BD9 586A  CEDD 5B29 A881 3F47 65C4"; }
     ];
   };
-  relrod = {
-    email = "ricky@elrod.me";
-    github = "relrod";
-    githubId = 43930;
-    name = "Ricky Elrod";
-  };
   rembo10 = {
     github = "rembo10";
     githubId = 801525;
diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
index 9bd15582bb78..6ce459567b9b 100644
--- a/pkgs/by-name/eb/eb-garamond/package.nix
+++ b/pkgs/by-name/eb/eb-garamond/package.nix
@@ -51,7 +51,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Digitization of the Garamond shown on the Egenolff-Berner specimen";
     maintainers = with lib.maintainers; [
       bengsparks
-      relrod
       rycee
     ];
     license = lib.licenses.ofl;
diff --git a/pkgs/by-name/fl/fldigi/package.nix b/pkgs/by-name/fl/fldigi/package.nix
index 9f54d31cbff7..182285fc212b 100644
--- a/pkgs/by-name/fl/fldigi/package.nix
+++ b/pkgs/by-name/fl/fldigi/package.nix
@@ -60,9 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Digital modem program";
     homepage = "https://sourceforge.net/projects/fldigi/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      relrod
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ha/hamlib_3/package.nix b/pkgs/by-name/ha/hamlib_3/package.nix
index 71c033a29767..3837bd3d1375 100644
--- a/pkgs/by-name/ha/hamlib_3/package.nix
+++ b/pkgs/by-name/ha/hamlib_3/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl2Plus
     ];
     homepage = "https://hamlib.sourceforge.net";
-    maintainers = with lib.maintainers; [ relrod ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
 })
diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
index 27d07cf1fbdd..f4077f5bcd80 100644
--- a/pkgs/by-name/ha/hamlib_4/package.nix
+++ b/pkgs/by-name/ha/hamlib_4/package.nix
@@ -82,10 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl2Plus
     ];
     homepage = "https://hamlib.sourceforge.net";
-    maintainers = with lib.maintainers; [
-      relrod
-      fstracke
-    ];
+    maintainers = with lib.maintainers; [ fstracke ];
     platforms = with lib.platforms; unix;
   };
 })
diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
index 1fc4d2163a0f..8ce752a604e6 100644
--- a/pkgs/by-name/ht/htop/package.nix
+++ b/pkgs/by-name/ht/htop/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       rob
-      relrod
       SuperSandro2000
       thiagokokada
     ];
diff --git a/pkgs/by-name/mi/minimodem/package.nix b/pkgs/by-name/mi/minimodem/package.nix
index ae4961f1fa6a..93d7875e3787 100644
--- a/pkgs/by-name/mi/minimodem/package.nix
+++ b/pkgs/by-name/mi/minimodem/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.whence.com/minimodem/";
     license = lib.licenses.gpl3Plus;
     platforms = with lib.platforms; linux;
-    maintainers = with lib.maintainers; [ relrod ];
+    maintainers = [ ];
     mainProgram = "minimodem";
   };
 }
diff --git a/pkgs/by-name/mo/monitoring-plugins/package.nix b/pkgs/by-name/mo/monitoring-plugins/package.nix
index f869775b5a15..ad6b0ccb6d80 100644
--- a/pkgs/by-name/mo/monitoring-plugins/package.nix
+++ b/pkgs/by-name/mo/monitoring-plugins/package.nix
@@ -97,10 +97,7 @@ stdenv.mkDerivation rec {
     description = "Official monitoring plugins for Nagios/Icinga/Sensu and others";
     homepage = "https://www.monitoring-plugins.org";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      relrod
-    ];
+    maintainers = with lib.maintainers; [ thoughtpolice ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/na/nagios/package.nix b/pkgs/by-name/na/nagios/package.nix
index 394d2affcac2..8e218af691bf 100644
--- a/pkgs/by-name/na/nagios/package.nix
+++ b/pkgs/by-name/na/nagios/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       immae
       thoughtpolice
-      relrod
       anthonyroussel
     ];
   };
diff --git a/pkgs/by-name/po/poly/package.nix b/pkgs/by-name/po/poly/package.nix
index bffa196606a2..e727c4a2cbab 100644
--- a/pkgs/by-name/po/poly/package.nix
+++ b/pkgs/by-name/po/poly/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.fontsquirrel.com/fonts/poly";
     license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ relrod ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sc/screenfetch/package.nix b/pkgs/by-name/sc/screenfetch/package.nix
index 0eb42a463723..1fc0242ee5a0 100644
--- a/pkgs/by-name/sc/screenfetch/package.nix
+++ b/pkgs/by-name/sc/screenfetch/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl3;
     homepage = "https://github.com/KittyKatt/screenFetch";
-    maintainers = with lib.maintainers; [ relrod ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "screenfetch";
   };
diff --git a/pkgs/by-name/so/source-code-pro/package.nix b/pkgs/by-name/so/source-code-pro/package.nix
index 2d2802264bd7..d8e83112e2e7 100644
--- a/pkgs/by-name/so/source-code-pro/package.nix
+++ b/pkgs/by-name/so/source-code-pro/package.nix
@@ -24,10 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Monospaced font family for user interface and coding environments";
-    maintainers = with lib.maintainers; [
-      relrod
-      coolcuber
-    ];
+    maintainers = with lib.maintainers; [ coolcuber ];
     platforms = lib.platforms.all;
     homepage = "https://adobe-fonts.github.io/source-code-pro/";
     license = lib.licenses.ofl;
diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index b4051de21330..0c2fc4fd5ee6 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -127,10 +127,7 @@ buildPythonPackage rec {
     homepage = "https://httpie.org/";
     changelog = "https://github.com/httpie/cli/blob/${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      antono
-      relrod
-    ];
+    maintainers = with lib.maintainers; [ antono ];
     mainProgram = "http";
   };
 }
