From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic_1: 1.10.24 -> 1.10.27
Date: Sat, 21 Nov 2026 21:08:42 +0000
Message-ID: <591477.patch.498f198ff0c4@nixpkgs.nixlore.dev>
In-Reply-To: <591477@nixpkgs.nixlore.dev>
References: <591477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591477/commits/498f198ff0c4a29f4ab08063d1bcd2c5128abd45
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic/releases/tag/v1.10.27

Fixes #591282
---
 pkgs/development/python-modules/pydantic/1.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index bc7c62c5a148..6b07b53ed208 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -18,13 +18,14 @@
   # tests
   distutils,
   pytest-mock,
+  pytest-timeout,
   pytest7CheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "1.10.24";
+  version = "1.10.27";
   pyproject = true;
 
   # https://github.com/pydantic/pydantic/pull/12263
@@ -34,7 +35,7 @@ buildPythonPackage rec {
     owner = "pydantic";
     repo = "pydantic";
     tag = "v${version}";
-    hash = "sha256-eDmVpo6tI6a1lfBOU7Bvq9Wv/+I959c7krYPzZEoQig=";
+    hash = "sha256-lfPOTJc6IrpC3UuMvxvnxNh/XdMH9VvKlwVGmlwzFMA=";
   };
 
   build-system = [
@@ -52,6 +53,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     distutils
     pytest-mock
+    pytest-timeout
     pytest7CheckHook
     writableTmpDirAsHomeHook
   ]
