From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.docling-core: relax typer constraint
Date: Wed, 18 Feb 2026 18:24:09 +0000
Message-ID: <491830.patch.924d60085321@nixpkgs.nixlore.dev>
In-Reply-To: <491830@nixpkgs.nixlore.dev>
References: <491830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491830/commits/924d600853213c90be7b90ab17ca9502d297fd86
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index d50320e3f4d1..e19e098dcbde 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -64,6 +64,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "pillow"
+    "typer"
   ];
 
   pythonImportsCheck = [
