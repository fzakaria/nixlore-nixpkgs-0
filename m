From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammers.tree-sitter-readline: init
Date: Fri, 06 Feb 2026 20:57:30 +0000
Message-ID: <487751.patch.957bc7ec6a82@nixpkgs.nixlore.dev>
In-Reply-To: <487751@nixpkgs.nixlore.dev>
References: <487751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487751/commits/957bc7ec6a8249fc348dd32ea41d1be5fe3821e8
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used to highlight, e.g., /etc/inputrc.
---
 .../parsing/tree-sitter/grammars/grammar-sources.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index eb0dfd430f97..1dc183b27ab5 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -844,6 +844,18 @@
     };
   };
 
+  readline = {
+    version = "1.1.1";
+    url = "github:tree-sitter-grammars/tree-sitter-readline";
+    hash = "sha256-cbQnAPtgMnA41CTI9OyY8WYvdlJOC9g0ZMbitNSvtmI=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        Stebalien
+      ];
+    };
+  };
+
   regex = {
     version = "0.25.0";
     url = "github:tree-sitter/tree-sitter-regex";
