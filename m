From: "0xferrous" <0xferrous@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter-grammars.tree-sitter-plank: init at 0.1.0
Date: Thu, 30 Apr 2026 07:10:59 +0000
Message-ID: <514979.patch.02b085bb9418@nixpkgs.nixlore.dev>
In-Reply-To: <514979@nixpkgs.nixlore.dev>
References: <514979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514979/commits/02b085bb9418bf1b5e38f7abd030b7a5531b5f30
X-GitHub-Login: 0xferrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix     | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index e58fe78ffd87..3590b69dbba0 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2000,6 +2000,19 @@
     };
   };
 
+  plank = {
+    version = "0.1.0";
+    url = "github:plankevm/plank-monorepo";
+    hash = "sha256-B2UmV5i2ELlmzyrR8iFIOQcSpHeRQl4I6lxakMskolg=";
+    location = "plank-tree-sitter";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        _0xferrous
+      ];
+    };
+  };
+
   po = {
     version = "0-unstable-2024-04-20";
     url = "github:erasin/tree-sitter-po";
