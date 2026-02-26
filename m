From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-robot: 1.1.2 -> 1.3.0
Date: Thu, 26 Feb 2026 19:04:28 +0000
Message-ID: <494459.patch.c362c105dccd@nixpkgs.nixlore.dev>
In-Reply-To: <494459@nixpkgs.nixlore.dev>
References: <494459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494459/commits/c362c105dccd635a92a6b0a39ed80de71730190f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/grammar-sources.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 87b94bfa0e78..7d4936eb9195 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -2192,9 +2192,9 @@
   };
 
   robot = {
-    version = "1.1.2";
+    version = "1.3.0";
     url = "github:Hubro/tree-sitter-robot";
-    hash = "sha256-M0Um0JYvxQDYC3kqIENCiEIdEPOPNa05/2idih/fWas=";
+    hash = "sha256-GJTZMIOrEXsfVzVigF2XKKDxchkOGv0zEya5o9k5ZnY=";
     meta = {
       license = lib.licenses.isc;
       maintainers = with lib.maintainers; [
