From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylance: 14.0.2 -> 14.0.3
Date: Wed, 18 Nov 2026 12:13:58 +0000
Message-ID: <589903.patch.5b4f261e1ee4@nixpkgs.nixlore.dev>
In-Reply-To: <589903@nixpkgs.nixlore.dev>
References: <589903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589903/commits/5b4f261e1ee48b29e714e8c28f714ed914236d80
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/pylance/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index bb66b04d0176..eb67fe94aa5e 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -40,14 +40,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylance";
-  version = "14.0.2";
+  version = "14.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lance-format";
     repo = "lance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EGj0kF4x3+Oor1mD/E+QxgViCU7X8okX3cSOUNy7KD4=";
+    hash = "sha256-Eu6t12cvS6Xw7iM8WDapHJLl9DFF1oO/tvHs8rYTFrQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-pfTNiy+5dAP/VB+kjv5IjtEFEWhR8lUK9L7mcze0dMA=";
+    hash = "sha256-SE95/5P/o81/sKPWoRDIbEzF2teJI/QFGa6Dn8ZH2AI=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
