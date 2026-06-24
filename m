From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] tree-sitter-grammars.tree-sitter-vim: 0.2.0-unstable-2023-05-05 -> 0.2.0-unstable-2026-02-26
Date: Wed, 24 Jun 2026 18:23:35 +0000
Message-ID: <535038.patch.118c36530299@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/118c365302996151a970146a32492eca8a187bb4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.

Closes #519036
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 70a3aa4b3ed6..6406dc0c5d82 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2988,10 +2988,10 @@
   };
 
   vim = {
-    version = "0.2.0-unstable-2023-05-05";
-    url = "github:vigoux/tree-sitter-viml";
-    rev = "7c317fbade4b40baa7babcd6c9097c157d148e60";
-    hash = "sha256-/TyPUBsKRcF9Ig8psqd4so2IMbHtTu4weJXgfd96Vrs=";
+    version = "0.2.0-unstable-2026-02-26";
+    url = "github:tree-sitter-grammars/tree-sitter-vim";
+    rev = "3092fcd99eb87bbd0fc434aa03650ba58bd5b43b";
+    hash = "sha256-MnLBFuJCJbetcS07fG5fkCwHtf/EcNP+Syf0Gn0K39c=";
     meta = {
       license = lib.licenses.mit;
     };
