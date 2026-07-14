From: "Fiona Schirm" <meow@fiona.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter-grammars.tree-sitter-linkerscript: init at 1.0.0
Date: Tue, 14 Jul 2026 21:15:24 +0000
Message-ID: <541950.patch.9447c6173a92@nixpkgs.nixlore.dev>
In-Reply-To: <541950@nixpkgs.nixlore.dev>
References: <541950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541950/commits/9447c6173a92d37f19fc2534622e9e8b3e6e44da
X-GitHub-Login: Fiona42069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/tree-sitter/grammars/grammar-sources.nix      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index de9d58c96f0e..c61242bd528e 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1493,6 +1493,18 @@
     };
   };
 
+  linkerscript = {
+    version = "1.0.0";
+    url = "github:tree-sitter-grammars/tree-sitter-linkerscript";
+    hash = "sha256-Do8MIcl5DJo00V4wqIbdVC0to+2YYwfy08QWqSLMkQA=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        fiona
+      ];
+    };
+  };
+
   llvm = {
     version = "1.1.0-unstable-2025-08-22";
     url = "github:benwilliamgraham/tree-sitter-llvm";
