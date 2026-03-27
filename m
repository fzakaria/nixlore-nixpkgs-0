From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter-grammars.tree-sitter-go-template: 0-unstable-2025-12-12 -> 0-unstable-2026-03-21
Date: Fri, 27 Mar 2026 14:06:24 +0000
Message-ID: <504113.patch.22b8ffa071a2@nixpkgs.nixlore.dev>
In-Reply-To: <504113@nixpkgs.nixlore.dev>
References: <504113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504113/commits/22b8ffa071a257b66ab1cc5dd4889d911abc44ea
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../parsing/tree-sitter/grammars/grammar-sources.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 882525f8aa03..cbf0969aebcf 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -910,10 +910,16 @@
   };
 
   go-template = {
-    version = "0-unstable-2025-12-12";
+    version = "0-unstable-2026-03-21";
     url = "github:ngalaiko/tree-sitter-go-template";
-    rev = "c59999dc449c29549f5735eaac31b938a13b6c14";
-    hash = "sha256-YKqpNkCRLX+89Ottw4KVXxrEsIPRUsWs0UwIgucHwdo=";
+    rev = "aa71f63de226c5592dfbfc1f29949522d7c95fac";
+    hash = "sha256-QSzUyRDGdBH9TaG3YCHnJp12WcR8kdbsZFIk8I+JW1Y=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        azahi
+      ];
+    };
   };
 
   godot-resource = {
