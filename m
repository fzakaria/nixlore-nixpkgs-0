From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnx: reduce test dependencies
Date: Sun, 16 Nov 2025 15:45:15 +0000
Message-ID: <462278.patch.0df9dcffbf81@nixpkgs.nixlore.dev>
In-Reply-To: <462278@nixpkgs.nixlore.dev>
References: <462278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462278/commits/0df9dcffbf810b9648586cc839e6d5a1a6409710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnx/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index 31875a10ca97..45cc91854ec7 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -19,12 +19,9 @@
   typing-extensions,
 
   # tests
-  google-re2,
-  nbval,
   parameterized,
   pillow,
   pytestCheckHook,
-  tabulate,
   writableTmpDirAsHomeHook,
 }:
 
@@ -63,13 +60,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    google-re2
-    ml-dtypes
-    nbval
     parameterized
     pillow
     pytestCheckHook
-    tabulate
     writableTmpDirAsHomeHook
   ];
 
