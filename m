From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-powershell: 0.25.10 -> 0.26.3
Date: Thu, 26 Feb 2026 08:21:19 +0000
Message-ID: <494287.patch.85ffea0ee6db@nixpkgs.nixlore.dev>
In-Reply-To: <494287@nixpkgs.nixlore.dev>
References: <494287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494287/commits/85ffea0ee6db05b4c3dc8b8b4332064d5f574f82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..3a748c14630d 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1966,9 +1966,9 @@
   };
 
   powershell = {
-    version = "0.25.10";
+    version = "0.26.3";
     url = "github:airbus-cert/tree-sitter-powershell";
-    hash = "sha256-xzDM1CdBY95XgLsEjqKWrwuIf/s6/2Q0XbxJRvOuL2o=";
+    hash = "sha256-ETuZcVSvHF5ILN6+xjWlQM5IiT/+dtxdSckrHJSJSWk=";
     meta = {
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
