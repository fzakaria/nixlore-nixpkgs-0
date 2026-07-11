From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/47] tree-sitter-grammars.tree-sitter-gnuplot: init at 0-unstable-2026-01-29
Date: Sat, 11 Jul 2026 08:50:29 +0000
Message-ID: <540679.patch.a09cf29dc663@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679/commits/a09cf29dc66387fa142cb6293b0334b421fd2cf6
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnuplot: fixup
---
 pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 33d289150be9..eb30a38a3dc2 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1045,6 +1045,15 @@
     };
   };
 
+  gnuplot = {
+    version = "0-unstable-2026-01-29";
+    url = "codeberg:maribu/tree-sitter-gnuplot";
+    rev = "21a3a3929facb964b3592daeb69119294ff84cf2";
+    hash = "sha256-2Z0CDtLOZ7LWffFboxO+tE0VWEkzNNodFMXr5PHQkoo=";
+    excludeBrokenTreeSitterJson = true;
+    meta.license = lib.licenses.bsd0;
+  };
+
   go = {
     version = "0.25.0";
     url = "github:tree-sitter/tree-sitter-go";
