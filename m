From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/57] tree-sitter-grammars.tree-sitter-objc: init
Date: Sun, 21 Jun 2026 21:12:19 +0000
Message-ID: <534037.patch.ac971060582f@nixpkgs.nixlore.dev>
In-Reply-To: <534037@nixpkgs.nixlore.dev>
References: <534037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534037/commits/ac971060582f840c158adc5c669e9a14f7830605
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 178561f27088..d2a78b5b174b 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1778,6 +1778,18 @@
     };
   };
 
+  objc = {
+    version = "3.0.2";
+    url = "github:tree-sitter-grammars/tree-sitter-objc";
+    hash = "sha256-aK8Cf8F05NzlXnYS47jPjSyouaajsr1H+vRg2aXsPrs=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        stunkymonkey
+      ];
+    };
+  };
+
   ocaml = {
     version = "0.24.2";
     url = "github:tree-sitter/tree-sitter-ocaml";
