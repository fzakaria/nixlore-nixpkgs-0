From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop yuriaisaka
Date: Wed, 21 Oct 2026 22:43:34 +0000
Message-ID: <577083.patch.a0c100a67dc6@nixpkgs.nixlore.dev>
In-Reply-To: <577083@nixpkgs.nixlore.dev>
References: <577083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577083/commits/a0c100a67dc6089674bbd94d8e53f5c1ca9dc2f9
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since March 2018, see #576595.
---
 maintainers/maintainer-list.nix                       | 6 ------
 pkgs/by-name/im/imagej/package.nix                    | 2 +-
 pkgs/by-name/li/libskk/package.nix                    | 2 +-
 pkgs/by-name/mi/microsoft-gsl/package.nix             | 5 +----
 pkgs/by-name/or/or-tools/pybind11-2.13.6.nix          | 5 +----
 pkgs/by-name/sk/skktools/package.nix                  | 2 +-
 pkgs/development/python-modules/autoflake/default.nix | 2 +-
 pkgs/development/python-modules/pybind11/3_0.nix      | 5 +----
 pkgs/development/python-modules/pybind11/default.nix  | 5 +----
 pkgs/tools/inputmethods/skk/skk-dicts/default.nix     | 5 +----
 10 files changed, 9 insertions(+), 30 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f959b8e8f6b2..f4e963de1343 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -32817,12 +32817,6 @@
     githubId = 255085068;
     name = "Yureka (WDZ)";
   };
-  yuriaisaka = {
-    email = "yuri.aisaka+nix@gmail.com";
-    github = "yuriaisaka";
-    githubId = 687198;
-    name = "Yuri Aisaka";
-  };
   yurkobb = {
     name = "Yury Bulka";
     email = "setthemfree@privacyrequired.com";
diff --git a/pkgs/by-name/im/imagej/package.nix b/pkgs/by-name/im/imagej/package.nix
index bdc27870bdcf..b4ac6d1b5cb1 100644
--- a/pkgs/by-name/im/imagej/package.nix
+++ b/pkgs/by-name/im/imagej/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ yuriaisaka ];
+    maintainers = [ ];
     mainProgram = "imagej";
   };
 })
diff --git a/pkgs/by-name/li/libskk/package.nix b/pkgs/by-name/li/libskk/package.nix
index 90fa81c8b875..8a4a17eab713 100644
--- a/pkgs/by-name/li/libskk/package.nix
+++ b/pkgs/by-name/li/libskk/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/ueno/libskk";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ yuriaisaka ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index 1f6a66c8ad19..7b93232c32f5 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -39,9 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Microsoft/GSL";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      yuriaisaka
-    ];
+    maintainers = with lib.maintainers; [ thoughtpolice ];
   };
 })
diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
index f3055b61e184..79ee7ba338c7 100644
--- a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
@@ -137,9 +137,6 @@ buildPythonPackage (finalAttrs: {
       bindings of existing C++ code.
     '';
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      yuriaisaka
-      dotlambda
-    ];
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 })
diff --git a/pkgs/by-name/sk/skktools/package.nix b/pkgs/by-name/sk/skktools/package.nix
index e051b94313cb..6dad20ea14df 100644
--- a/pkgs/by-name/sk/skktools/package.nix
+++ b/pkgs/by-name/sk/skktools/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/skk-dev/skktools";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ yuriaisaka ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
diff --git a/pkgs/development/python-modules/autoflake/default.nix b/pkgs/development/python-modules/autoflake/default.nix
index 5379e2dda5dd..eb4b4813f69b 100644
--- a/pkgs/development/python-modules/autoflake/default.nix
+++ b/pkgs/development/python-modules/autoflake/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/PyCQA/autoflake";
     changelog = "https://github.com/PyCQA/autoflake/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yuriaisaka ];
+    maintainers = [ ];
     mainProgram = "autoflake";
   };
 })
diff --git a/pkgs/development/python-modules/pybind11/3_0.nix b/pkgs/development/python-modules/pybind11/3_0.nix
index 7e09806ce552..65762e9528bf 100644
--- a/pkgs/development/python-modules/pybind11/3_0.nix
+++ b/pkgs/development/python-modules/pybind11/3_0.nix
@@ -113,9 +113,6 @@ buildPythonPackage (finalAttrs: {
       bindings of existing C++ code.
     '';
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      yuriaisaka
-      dotlambda
-    ];
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 })
diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index bb25d5dae068..d026c907682a 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -113,9 +113,6 @@ buildPythonPackage (finalAttrs: {
       bindings of existing C++ code.
     '';
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      yuriaisaka
-      dotlambda
-    ];
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 })
diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index ef4c0a8dd252..208fcbd99b54 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -80,10 +80,7 @@ let
             SKK Japanese input method.
           '';
           homepage = "https://github.com/skk-dev/dict";
-          maintainers = with lib.maintainers; [
-            yuriaisaka
-            midchildan
-          ];
+          maintainers = with lib.maintainers; [ midchildan ];
           platforms = lib.platforms.all;
         };
       };
