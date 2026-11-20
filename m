From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] tree-sitter-grammars.tree-sitter-markdown-inline: share source with markdown
Date: Fri, 20 Nov 2026 18:46:43 +0000
Message-ID: <590959.patch.34b8960714e8@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/34b8960714e8bf087bd52a7d65fec0bb9c32b10c
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index e5788ff32888..77dfda72e8b4 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1858,15 +1858,9 @@ self: {
     };
   };
 
-  markdown-inline = {
+  markdown-inline = self.markdown // {
     language = "markdown_inline";
-    version = "0.5.4";
-    url = "github:tree-sitter-grammars/tree-sitter-markdown";
-    hash = "sha256-8T5EiN8t6nMaKndAxff1hl2DIAhTQY/58oavD9ZrJ5c=";
     location = "tree-sitter-markdown-inline";
-    meta = {
-      license = lib.licenses.mit;
-    };
   };
 
   matlab = {
