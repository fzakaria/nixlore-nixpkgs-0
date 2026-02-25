From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-unison: 0-unstable-2025-03-06 -> 2.1.3-unstable-2026-02-27
Date: Wed, 25 Feb 2026 10:00:20 +0000
Message-ID: <493971.patch.bdf8fbf3b744@nixpkgs.nixlore.dev>
In-Reply-To: <493971@nixpkgs.nixlore.dev>
References: <493971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493971/commits/bdf8fbf3b7442e0d0565bbe874d2633851146b64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..57e844fa6b03 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2757,10 +2757,10 @@
   };
 
   unison = {
-    version = "0-unstable-2025-03-06";
+    version = "2.1.3-unstable-2026-02-27";
     url = "github:kylegoetz/tree-sitter-unison";
-    rev = "169e7f748a540ec360c0cb086b448faad012caa4";
-    hash = "sha256-0HOLtLh1zRdaGQqchT5zFegWKJHkQe9r7DGKL6sSkPo=";
+    rev = "10365cc70ab2b2de85ea7ab35cf6b7636c36ce8b";
+    hash = "sha256-l6X2x5lGlUhyf6Pr6lWd4aWacz7vmvtHVyM4qqPO8zg=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
