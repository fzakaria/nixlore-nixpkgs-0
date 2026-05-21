From: "stealingudc" <vladimirdamian23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-haxe: init
Date: Thu, 21 May 2026 17:16:25 +0000
Message-ID: <522727.patch.7cb7a26e1cda@nixpkgs.nixlore.dev>
In-Reply-To: <522727@nixpkgs.nixlore.dev>
References: <522727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522727/commits/7cb7a26e1cda92b4df017d5890b386fb03f0c57b
X-GitHub-Login: stealingudc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index ac828b09fd5e..da32aca5a9c6 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1072,6 +1072,15 @@
     };
   };
 
+  haxe = {
+    version = "0.6.0";
+    url = "github:vantreeseba/tree-sitter-haxe";
+    hash = "sha256-i/wNeZwHDu1hcPXLjjjndiD4Qd/h8pxnKQkdZ5yzQg4=";
+    meta = {
+      license = lib.licenses.mit;
+    };
+  };
+
   hcl = {
     version = "1.2.0";
     url = "github:tree-sitter-grammars/tree-sitter-hcl";
