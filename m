From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] python3Packages.tokenizers: 0.23.2 -> 0.23.3
Date: Thu, 01 Oct 2026 08:54:48 +0000
Message-ID: <568954.patch.97fabe2df47f@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/97fabe2df47f33a77991754df50012bdae8e9cdf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/tokenizers/compare/v0.23.2...v0.23.3

Changelog: https://github.com/huggingface/tokenizers/releases/tag/v0.23.3

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/tokenizers/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
index a8fd18a280fb..02adf07ee7b2 100644
--- a/pkgs/development/python-modules/tokenizers/default.nix
+++ b/pkgs/development/python-modules/tokenizers/default.nix
@@ -56,7 +56,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "tokenizers";
-  version = "0.23.2";
+  version = "0.23.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -64,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "tokenizers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-liHx1YRFZC/PUNiv1MJyb9oAw7/xHbaRbFsn1n8gtuI=";
+    hash = "sha256-vpEkYbELFqS1Jt3q0AxCAkmMO5uiCwkYS0ugicQz7Bc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -74,7 +74,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-AVmmOqyH1iX5agDjB58SpzHuk56aV2d1lvopVcR6u4s=";
+    hash = "sha256-LODG+UHDXT5KeJpzytD+tZx5SHydfE8KqzEtwL0iy/o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/bindings/python";
