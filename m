From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/47] tree-sitter-grammars.tree-sitter-go-format-string: init at 1.1.0
Date: Sat, 11 Jul 2026 08:50:30 +0000
Message-ID: <540679.patch.2d8d120688ce@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679/commits/2d8d120688ceb069b17a0eaeac5d8900de77477b
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index eb30a38a3dc2..34527b1a349b 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1063,6 +1063,13 @@
     };
   };
 
+  go-format-string = {
+    version = "1.1.0";
+    url = "codeberg:kpbaks/tree-sitter-go-format-string";
+    hash = "sha256-Em9uodgqj1TXyZieLuwrYouth5r4UvZoBFSSbzAqJE0=";
+    meta.license = lib.licenses.mit;
+  };
+
   go-template = {
     version = "0-unstable-2026-03-21";
     url = "github:ngalaiko/tree-sitter-go-template";
