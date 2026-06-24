From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] tree-sitter-grammars.tree-sitter-uxntal: 0-unstable-2024-03-23 -> 0-unstable-2024-05-05
Date: Wed, 24 Jun 2026 18:23:34 +0000
Message-ID: <535038.patch.1c7b91afe54c@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/1c7b91afe54cf3b2e024eb1a56b5ca12f189f0c3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to community-maintained tree-sitter-grammars organization.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 4723b13a549f..70a3aa4b3ed6 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2901,10 +2901,10 @@
   };
 
   uxntal = {
-    version = "0-unstable-2024-03-23";
-    url = "github:Jummit/tree-sitter-uxntal";
-    rev = "1a44f8d31053096b79c52f10a39da12479edbf64";
-    hash = "sha256-S6B2K2eqHktLknpfTATR5fZYE8+W1BvOYTSNTwslSVg=";
+    version = "0-unstable-2024-05-05";
+    url = "github:tree-sitter-grammars/tree-sitter-uxntal";
+    rev = "ad9b638b914095320de85d59c49ab271603af048";
+    hash = "sha256-hR0EaYv1++MJ0pdBl3ZtyEljitnp5hgFWQa9F6b1KE4=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
