From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] tree-sitter-grammars.tree-sitter-go-template-helm: share source with go-template
Date: Fri, 20 Nov 2026 18:46:47 +0000
Message-ID: <590959.patch.ea95eeff67ad@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/ea95eeff67adc90c292a8cb4ef0664b57c523398
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix      | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 5a4043b2ba5b..416b5739cebe 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1078,18 +1078,8 @@ self: {
     };
   };
 
-  go-template-helm = {
-    version = "0-unstable-2026-03-21";
-    url = "github:ngalaiko/tree-sitter-go-template";
-    rev = "aa71f63de226c5592dfbfc1f29949522d7c95fac";
-    hash = "sha256-QSzUyRDGdBH9TaG3YCHnJp12WcR8kdbsZFIk8I+JW1Y=";
+  go-template-helm = self.go-template // {
     location = "dialects/helm";
-    meta = {
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        azahi
-      ];
-    };
   };
 
   godot-resource = {
