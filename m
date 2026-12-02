From: "Kira Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: kiranshila -> activexray
Date: Wed, 02 Dec 2026 21:07:35 +0000
Message-ID: <596804.patch.12ad1df1c522@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804/commits/12ad1df1c522c5b2dde942327f99a556cdea3000
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed github handle and moved email address.
---
 maintainers/maintainer-list.nix                      | 12 ++++++------
 pkgs/by-name/ca/calceph/package.nix                  |  2 +-
 pkgs/by-name/ca/casacore/package.nix                 |  2 +-
 pkgs/by-name/ca/casacpp/package.nix                  |  2 +-
 pkgs/by-name/en/enzyme/package.nix                   |  2 +-
 pkgs/by-name/li/libsakura/package.nix                |  2 +-
 pkgs/by-name/su/supernovas/package.nix               |  2 +-
 .../python-modules/allantools/default.nix            |  2 +-
 .../python-modules/casaconfig/default.nix            |  2 +-
 .../development/python-modules/casatasks/default.nix |  2 +-
 .../development/python-modules/casatools/default.nix |  2 +-
 11 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d1d1d1d88fb..b9b485a2b803 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -686,6 +686,12 @@
     githubId = 124545;
     name = "Anthony Cowley";
   };
+  activexray = {
+    email = "me@4ktb.xyz";
+    name = "Kira Shila";
+    github = "activexray";
+    githubId = 6305359;
+  };
   acture = {
     email = "acturea@gmail.com";
     github = "Acture";
@@ -15667,12 +15673,6 @@
     github = "kira-bruneau";
     githubId = 382041;
   };
-  kiranshila = {
-    email = "me@kiranshila.com";
-    name = "Kiran Shila";
-    github = "activexray";
-    githubId = 6305359;
-  };
   KirCK = {
     email = "Arikkenebas09@gmail.com";
     github = "AristarkhKenebas";
diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
index 0556f3038167..e39f1cd8f47b 100644
--- a/pkgs/by-name/ca/calceph/package.nix
+++ b/pkgs/by-name/ca/calceph/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       cecill-b
       cecill-c
     ];
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
index 9fc1966dc081..3da24e82450b 100644
--- a/pkgs/by-name/ca/casacore/package.nix
+++ b/pkgs/by-name/ca/casacore/package.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://casacore.github.io/casacore/";
     changelog = "https://github.com/casacore/casacore/blob/master/CHANGES.md";
     description = "Suite of C++ libraries for radio astronomy data processing";
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
     license = lib.licenses.lgpl2Only;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/ca/casacpp/package.nix b/pkgs/by-name/ca/casacpp/package.nix
index 8bb59b2a65d4..40729e8dc86c 100644
--- a/pkgs/by-name/ca/casacpp/package.nix
+++ b/pkgs/by-name/ca/casacpp/package.nix
@@ -133,6 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://casa.nrao.edu/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
   };
 })
diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index 4578c8a403a0..94eb8a4d19d0 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -42,7 +42,7 @@ llvmPackages.stdenv.mkDerivation rec {
   meta = {
     homepage = "https://enzyme.mit.edu/";
     description = "High-performance automatic differentiation of LLVM and MLIR";
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
     platforms = lib.platforms.all;
     license = with lib.licenses; [
       asl20
diff --git a/pkgs/by-name/li/libsakura/package.nix b/pkgs/by-name/li/libsakura/package.nix
index 93183b65c521..327d4c8174eb 100644
--- a/pkgs/by-name/li/libsakura/package.nix
+++ b/pkgs/by-name/li/libsakura/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://tnakazato.github.io/sakura/";
     changelog = "https://github.com/tnakazato/sakura/releases/tag/${finalAttrs.pname}-${finalAttrs.version}";
     description = "Thread-safe library for signal processing in radio astronomy";
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
     license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/su/supernovas/package.nix b/pkgs/by-name/su/supernovas/package.nix
index cf0cd272c6a5..8f76df5da5fb 100644
--- a/pkgs/by-name/su/supernovas/package.nix
+++ b/pkgs/by-name/su/supernovas/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-performance astrometry library for C/C++";
     homepage = "https://smithsonian.github.io/SuperNOVAS/";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/python-modules/allantools/default.nix b/pkgs/development/python-modules/allantools/default.nix
index bee02d49a251..f50239bc0b45 100644
--- a/pkgs/development/python-modules/allantools/default.nix
+++ b/pkgs/development/python-modules/allantools/default.nix
@@ -47,6 +47,6 @@ buildPythonPackage rec {
     description = "Allan deviation and related time & frequency statistics library in Python";
     homepage = "https://github.com/aewallin/allantools";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
   };
 }
diff --git a/pkgs/development/python-modules/casaconfig/default.nix b/pkgs/development/python-modules/casaconfig/default.nix
index 3a7c67f08d4d..e56d8cbae662 100644
--- a/pkgs/development/python-modules/casaconfig/default.nix
+++ b/pkgs/development/python-modules/casaconfig/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     description = "Reference data and converters for CASA operation";
     homepage = "https://casa.nrao.edu/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix
index 9f0636c01f46..92b04e5478d0 100644
--- a/pkgs/development/python-modules/casatasks/default.nix
+++ b/pkgs/development/python-modules/casatasks/default.nix
@@ -99,6 +99,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://casa.nrao.edu/";
     license = lib.licenses.lgpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
   };
 })
diff --git a/pkgs/development/python-modules/casatools/default.nix b/pkgs/development/python-modules/casatools/default.nix
index 0e65b917466a..f7f806aa521f 100644
--- a/pkgs/development/python-modules/casatools/default.nix
+++ b/pkgs/development/python-modules/casatools/default.nix
@@ -132,6 +132,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://casa.nrao.edu/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ kiranshila ];
+    maintainers = with lib.maintainers; [ activexray ];
   };
 })
