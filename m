From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.compressed-tensors: 0.18.0 -> 0.20.1
Date: Wed, 02 Dec 2026 22:21:00 +0000
Message-ID: <596833.patch.8fbd4467dea9@nixpkgs.nixlore.dev>
In-Reply-To: <596833@nixpkgs.nixlore.dev>
References: <596833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596833/commits/8fbd4467dea98e89e4e812110b19c2257270cca8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa5b01331d8e8b247b50e9a0ded8b09f5f7cfb01)
---
 .../python-modules/compressed-tensors/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index b5d58068af42..9c9fe4294c27 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -17,6 +17,7 @@
 
   # tests
   accelerate,
+  datasets,
   nbconvert,
   nbformat,
   pytestCheckHook,
@@ -25,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "compressed-tensors";
-  version = "0.18.0";
+  version = "0.20.1";
   pyproject = true;
 
   # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
@@ -33,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "vllm-project";
     repo = "compressed-tensors";
     tag = finalAttrs.version;
-    hash = "sha256-cbHP2YZgG0UY+rrcOKKwtgwga2pEZaEEMoJqq57pFb0=";
+    hash = "sha256-4ZpqAqXk6nn4IkGeXnzWheP2MBJxVqRBtjVbRSqpl9g=";
   };
 
   postPatch = ''
@@ -58,6 +59,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     accelerate
+    datasets
     nbconvert
     nbformat
     pytestCheckHook
