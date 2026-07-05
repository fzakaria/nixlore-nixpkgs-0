From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytorch-pfn-extras: add missing depenency pyyaml
Date: Sun, 05 Jul 2026 00:01:54 +0000
Message-ID: <538538.patch.405415e16dd5@nixpkgs.nixlore.dev>
In-Reply-To: <538538@nixpkgs.nixlore.dev>
References: <538538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538538/commits/405415e16dd5c34e2a2e260439f6b6ad0bad0c27
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytorch-pfn-extras/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
index 8e7fed21b184..f0c5095ac67f 100644
--- a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
+++ b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
@@ -18,6 +18,7 @@
   onnx,
   pyparsing,
   pytestCheckHook,
+  pyyaml,
   torchvision,
 }:
 
@@ -44,8 +45,9 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     onnx
-    pytestCheckHook
     pyparsing
+    pytestCheckHook
+    pyyaml
     torchvision
   ];
 
