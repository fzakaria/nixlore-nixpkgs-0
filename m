From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-sql: 0.3.11 -> 0.3.13
Date: Sat, 21 Nov 2026 19:26:47 +0000
Message-ID: <591430.patch.0e1abeb5fba0@nixpkgs.nixlore.dev>
In-Reply-To: <591430@nixpkgs.nixlore.dev>
References: <591430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591430/commits/0e1abeb5fba01fb2cda31567717010eb99703b77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tree-sitter-sql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
index 06d99deef99a..c3b474f9d14f 100644
--- a/pkgs/development/python-modules/tree-sitter-sql/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-sql/default.nix
@@ -13,7 +13,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "tree-sitter-sql";
-  version = "0.3.11";
+  version = "0.3.13";
   pyproject = true;
 
   # The git tree does not contain the generated parser (`src/parser.c`), which is required for
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/DerekStride/tree-sitter-sql#readme
   src = fetchurl {
     url = "https://github.com/DerekStride/tree-sitter-sql/releases/download/v${finalAttrs.version}/tree-sitter-sql-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-qXoyTq6cge1o9uFiubM/iRH8ZELKopUOV8SY4kYNE4c=";
+    hash = "sha256-TBwDF9ROrqEB834V8y9M5J/gYYVkJVj7pM7Fa3xMb3o=";
   };
 
   sourceRoot = ".";
