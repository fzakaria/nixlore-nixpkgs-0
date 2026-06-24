From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] tree-sitter-grammars.tree-sitter-toml: 0.5.1-unstable-2022-04-21 -> 0.5.1-unstable-2024-12-03
Date: Wed, 24 Jun 2026 18:23:33 +0000
Message-ID: <535038.patch.ecd21b8d25d9@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/ecd21b8d25d98d891602af5319ebf8dc38626dee
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.

Closes #519037
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index b668e303bf83..4723b13a549f 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2787,10 +2787,10 @@
   };
 
   toml = {
-    version = "0.5.1-unstable-2022-04-21";
-    url = "github:tree-sitter/tree-sitter-toml";
-    rev = "342d9be207c2dba869b9967124c679b5e6fd0ebe";
-    hash = "sha256-V2c7K16g8PikE9eNgrM6iUDiu4kzBvHMFQwfkph+8QI=";
+    version = "0.5.1-unstable-2024-12-03";
+    url = "github:tree-sitter-grammars/tree-sitter-toml";
+    rev = "64b56832c2cffe41758f28e05c756a3a98d16f41";
+    hash = "sha256-m9RlGkHiOL/PNENrdEPqtPlahSqGymsx7gZrCoN/Lsk=";
     meta = {
       license = lib.licenses.mit;
     };
