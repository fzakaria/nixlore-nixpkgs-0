From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.av: 17.0.1 -> 19.0.1
Date: Thu, 08 Oct 2026 05:40:29 +0000
Message-ID: <571616.patch.c1ec4359e9b0@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616/commits/c1ec4359e9b0c8d8064c13a08581ab69cf6aaf62
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PyAV-Org/PyAV/blob/v19.0.1/CHANGELOG.rst
---
 pkgs/development/python-modules/av/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 006cd2ee46d0..55da8d035731 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  cython,
+  cython_3_3,
   setuptools,
 
   # nativeBuildInputs
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "av";
-  version = "17.0.1";
+  version = "19.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,11 +32,11 @@ buildPythonPackage (finalAttrs: {
     owner = "PyAV-Org";
     repo = "PyAV";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IS+qSwvpNbhOazkgZh9hzzaTLxSgU7uZjGmaOIkhskc=";
+    hash = "sha256-QH/cHXR6Vo/Bg5tiwq2Avjb0ITTBWodgpAgqJGpvzh4=";
   };
 
   build-system = [
-    cython
+    cython_3_3
     setuptools
   ];
 
@@ -78,14 +78,12 @@ buildPythonPackage (finalAttrs: {
     "av.container"
     "av._core"
     "av.datasets"
-    "av.descriptor"
     "av.dictionary"
     "av.error"
     "av.filter"
     "av.format"
     "av.frame"
     "av.logging"
-    "av.option"
     "av.packet"
     "av.plane"
     "av.stream"
