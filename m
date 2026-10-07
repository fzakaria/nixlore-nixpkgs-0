From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.energyzero: 5.0.2 -> 5.1.0
Date: Wed, 07 Oct 2026 16:29:23 +0000
Message-ID: <571402.patch.42672c12a38d@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/42672c12a38dfc4cbc981745484d6f1647de3b6b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/klaasnicolaas/python-energyzero/releases/tag/v5.1.0
---
 pkgs/development/python-modules/energyzero/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/energyzero/default.nix b/pkgs/development/python-modules/energyzero/default.nix
index ee609300520c..0e17e46b4c50 100644
--- a/pkgs/development/python-modules/energyzero/default.nix
+++ b/pkgs/development/python-modules/energyzero/default.nix
@@ -9,20 +9,20 @@
   pytest-cov-stub,
   pytest-freezer,
   pytestCheckHook,
-  syrupy,
+  syrupy_6,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "energyzero";
-  version = "5.0.2";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-energyzero";
     tag = "v${version}";
-    hash = "sha256-Vkx+Exvq3gafnz/aY3Tw462rJHanPlOPh7S6oXVi07I=";
+    hash = "sha256-jEXSKg8U6I64fc7nU6FyPbJXMR/XwjGm8LrEZgwQNEE=";
   };
 
   postPatch = ''
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     pytest-cov-stub
     pytest-freezer
     pytestCheckHook
-    syrupy
+    syrupy_6
   ];
 
   pythonImportsCheck = [ "energyzero" ];
