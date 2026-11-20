From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] tree-sitter-grammars.tree-sitter-dtd: share source with xml
Date: Fri, 20 Nov 2026 18:46:44 +0000
Message-ID: <590959.patch.ab17fe8920c1@nixpkgs.nixlore.dev>
In-Reply-To: <590959@nixpkgs.nixlore.dev>
References: <590959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590959/commits/ab17fe8920c19bfba5ea19d88daee34497115968
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix     | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 77dfda72e8b4..19c1e12d1b6d 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -581,18 +581,7 @@ self: {
     meta.license = lib.licenses.agpl3Only;
   };
 
-  dtd = {
-    version = "0.7.0-unstable-2026-01-21";
-    url = "github:tree-sitter-grammars/tree-sitter-xml";
-    rev = "5000ae8f22d11fbe93939b05c1e37cf21117162d";
-    hash = "sha256-QN+jQx1CrTbYpmM9mLUfjWcymGsa0Th7LVgk4thnQXU=";
-    meta = {
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [
-        aciceri
-      ];
-    };
-  };
+  dtd = self.xml;
 
   dune = rec {
     version = "0.1.1";
