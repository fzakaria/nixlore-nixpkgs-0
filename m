From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] tree-sitter-grammars.tree-sitter-gotmpl: 0-unstable-2022-07-19 -> 0-unstable-2026-03-21
Date: Wed, 24 Jun 2026 18:23:20 +0000
Message-ID: <535038.patch.6f77dbb67410@nixpkgs.nixlore.dev>
In-Reply-To: <535038@nixpkgs.nixlore.dev>
References: <535038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535038/commits/6f77dbb67410923ab9776c22927b2146c1698c50
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrated to active ngalaiko fork.
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 4da745838d8d..72d2006cfe79 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -983,10 +983,10 @@
   };
 
   gotmpl = {
-    version = "0-unstable-2022-07-19";
-    url = "github:dannylongeuay/tree-sitter-go-template";
-    rev = "395a33e08e69f4155156f0b90138a6c86764c979";
-    hash = "sha256-YlPX74tEgCxGm2GYqYvQ0ouzTZ4x5/R+hkP+lBuOLGw=";
+    version = "0-unstable-2026-03-21";
+    url = "github:ngalaiko/tree-sitter-go-template";
+    rev = "aa71f63de226c5592dfbfc1f29949522d7c95fac";
+    hash = "sha256-QSzUyRDGdBH9TaG3YCHnJp12WcR8kdbsZFIk8I+JW1Y=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
