From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.scikit-rf: 1.9.0 -> 2.2.0
Date: Fri, 13 Nov 2026 19:53:07 +0000
Message-ID: <587817.patch.4e7b5b965d15@nixpkgs.nixlore.dev>
In-Reply-To: <587817@nixpkgs.nixlore.dev>
References: <587817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587817/commits/4e7b5b965d151368b8a12a396b2d4e0cefc82552
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-rf/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index 76f04548fd00..c06ecc2400f7 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -8,7 +8,7 @@
   pandas,
   matplotlib,
   nbval,
-  pyvisa,
+  pyvisa-py,
   networkx,
   ipython,
   ipykernel,
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-rf";
-  version = "1.9.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-rf";
     repo = "scikit-rf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iOKTQOOJTsj6YIQaJVWFcp9HdUEj43aytpo7VzItxr8=";
+    hash = "sha256-g8JDTGwvijnS0LJBHn50gdfahqMovs+A1uWDAyZdHu0=";
   };
 
   build-system = [ setuptools ];
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     plot = [ matplotlib ];
     xlsx = [ openpyxl ];
     netw = [ networkx ];
-    visa = [ pyvisa ];
+    visa = [ pyvisa-py ];
     docs = [
       ipython
       ipykernel
@@ -70,7 +70,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-mock
     matplotlib
-    pyvisa
+    pyvisa-py
     openpyxl
     networkx
     pytestCheckHook
