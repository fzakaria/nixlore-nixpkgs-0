From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.tree-sitter-sql: add changelog to meta
Date: Sat, 27 Sep 2025 11:26:35 +0000
Message-ID: <446622.patch.1d6e29aa6570@nixpkgs.nixlore.dev>
In-Reply-To: <446622@nixpkgs.nixlore.dev>
References: <446622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446622/commits/1d6e29aa65703491d574885f10b6ac1810e6ea4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tree-sitter-sql/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tree-sitter-sql/default.nix b/pkgs/development/python-modules/tree-sitter-sql/default.nix
index cbb332410241..91d83cdd43fb 100644
--- a/pkgs/development/python-modules/tree-sitter-sql/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-sql/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage rec {
   meta = {
     description = "Sql grammar for tree-sitter";
     homepage = "https://github.com/DerekStride/tree-sitter-sql";
+    changelog = "https://github.com/DerekStride/tree-sitter-sql/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pcboy ];
   };
