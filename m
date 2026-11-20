From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tree-sitter-grammars.tree-sitter-ocaml-interface: 0.24.2 -> 0.25.0, share source with ocaml
Date: Fri, 20 Nov 2026 18:46:49 +0000
Message-ID: <590959.patch.23564e6d232c@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/23564e6d232c4cdbef0c9ec037207b4f2c0812d1
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 655dd3f26859..8539ec639ebf 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2029,14 +2029,8 @@ self: {
     };
   };
 
-  ocaml-interface = {
+  ocaml-interface = self.ocaml // {
     language = "ocaml_interface";
-    version = "0.24.2";
-    url = "github:tree-sitter/tree-sitter-ocaml";
-    hash = "sha256-fRC7sd/INCESwYCiRsuOJkOnqWnNUpjwrNoEzlaOscA=";
-    meta = {
-      license = lib.licenses.mit;
-    };
   };
 
   ocamllex = {
