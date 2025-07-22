From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] carburetor: 5.0.0 -> 5.1.1
Date: Tue, 22 Jul 2025 14:03:58 +0000
Message-ID: <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
In-Reply-To: <427457@nixpkgs.nixlore.dev>
References: <427457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427457/commits/c87da712e4ee7f6c5e331107d4778eb2cf8cd969
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tractor: 5.0.0 -> 5.1.0
---
 pkgs/by-name/ca/carburetor/package.nix | 11 ++---------
 pkgs/by-name/tr/tractor/package.nix    |  4 ++--
 2 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
index 4cccefa0e2c6..c7d96c44cede 100644
--- a/pkgs/by-name/ca/carburetor/package.nix
+++ b/pkgs/by-name/ca/carburetor/package.nix
@@ -14,7 +14,7 @@
 }:
 let
   # This package should be updated together with pkgs/by-name/tr/tractor/package.nix
-  version = "5.0.0";
+  version = "5.1.1";
 in
 python3Packages.buildPythonApplication {
 
@@ -28,16 +28,9 @@ python3Packages.buildPythonApplication {
     owner = "tractor";
     repo = "carburetor";
     tag = version;
-    hash = "sha256-Z67bqjogPz5sz6JwM68z1jsaqvRBAOMDeBLcyLo+QLY=";
+    hash = "sha256-mHuD9fxHTmTfEdAsiqTtFVzxXEjD8VIDNDKF2RjcAUg=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://framagit.org/tractor/carburetor/-/commit/620b70288942497abc20ad26c043b593f66e9e3b.diff";
-      hash = "sha256-oFKLjvu+fwgyU4FIUb2K8jwXOP34P3pEazOhofwveJw=";
-    })
-  ];
-
   build-system = [
     meson
     python3Packages.meson-python
diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
index 71f0c8bfb47b..29fe4d6d3cb1 100644
--- a/pkgs/by-name/tr/tractor/package.nix
+++ b/pkgs/by-name/tr/tractor/package.nix
@@ -17,7 +17,7 @@
 
 let
   # This package should be updated together with pkgs/by-name/ca/carburetor/package.nix
-  version = "5.0.0";
+  version = "5.1.0";
 in
 python3Packages.buildPythonApplication {
   pname = "tractor";
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication {
     owner = "tractor";
     repo = "tractor";
     tag = version;
-    hash = "sha256-KyVL3dFofoi2TRtZo557X9P/RD16v94VuWdtdAskZk4=";
+    hash = "sha256-pyGDxHOpaZutUhXRwGAN77fGNn68EWIGgWu80avkuSI=";
   };
 
   patches = [ ./fix-gsettings-schema.patch ];
