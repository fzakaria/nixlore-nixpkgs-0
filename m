From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter.grammars.tree-sitter-odoc: init at 0.2.0
Date: Sun, 04 Oct 2026 22:44:13 +0000
Message-ID: <570307.patch.39faed52ae1d@nixpkgs.nixlore.dev>
In-Reply-To: <570307@nixpkgs.nixlore.dev>
References: <570307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570307/commits/39faed52ae1dddfc96e49377e13a0cd8b6bd9b99
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code Opus 5.6
---
 .../tr/tree-sitter/grammars/grammar-sources.nix    | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 3220b170eed9..2d269cfc80fa 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -2089,6 +2089,20 @@
     };
   };
 
+  odoc = rec {
+    version = "0.2.0";
+    url = "github:tmcgilchrist/tree-sitter-odoc?ref=${version}";
+    hash = "sha256-hLx5spgka2fW7L2yjdDvNxRcEwcZsGGQ9Xd5bFITg8A=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        leungbk
+      ];
+    };
+    # Missing required `metadata.links`
+    excludeBrokenTreeSitterJson = true;
+  };
+
   ohm = {
     version = "0-unstable-2025-12-12";
     url = "github:novusnota/tree-sitter-ohm";
