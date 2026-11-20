From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] tree-sitter-grammars.tree-sitter-tsx: share source with typescript
Date: Fri, 20 Nov 2026 18:46:42 +0000
Message-ID: <590959.patch.09137512a25c@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/09137512a25cafd18e13d3f64b6b0b05e4ad59f8
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 6b7da3190db8..e5788ff32888 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -3254,14 +3254,7 @@ self: {
     };
   };
 
-  tsx = {
-    version = "0.23.2";
-    url = "github:tree-sitter/tree-sitter-typescript";
-    hash = "sha256-CU55+YoFJb6zWbJnbd38B7iEGkhukSVpBN7sli6GkGY=";
-    meta = {
-      license = lib.licenses.mit;
-    };
-  };
+  tsx = self.typescript;
 
   turtle = {
     version = "0.1.0-unstable-2024-07-02";
