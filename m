From: "Kyle Chui" <kyle.chui+github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-odoc: init at 0.1.1
Date: Tue, 21 Jul 2026 02:18:46 +0000
Message-ID: <544047.patch.2af693f8012a@nixpkgs.nixlore.dev>
In-Reply-To: <544047@nixpkgs.nixlore.dev>
References: <544047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544047/commits/2af693f8012ac121a288c5fbb26c5b5d6edae040
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tree-sitter grammar for the `odoc` language, which can be injected in
`comment` and `doc_comment` nodes for the `ocaml` language.
---
 .../tr/tree-sitter/grammars/grammar-sources.nix      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
index 2282eced7c85..14594c954652 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/grammar-sources.nix
@@ -1851,6 +1851,18 @@
     };
   };
 
+  odoc = rec {
+    version = "0.1.1";
+    url = "github:tmcgilchrist/tree-sitter-odoc?ref=${version}";
+    rev = "c98439dc63d25f29304a20693cbcb6fea7152183";
+    hash = "sha256-FaaH9+OS/teC1JiCaMmswTaba2AeXeBneOyk/hWOPBA=";
+    meta = {
+      license = lib.licenses.mit;
+    };
+    # Missing repository, funding, and author URLs
+    excludeBrokenTreeSitterJson = true;
+  };
+
   ohm = {
     version = "0-unstable-2025-12-12";
     url = "github:novusnota/tree-sitter-ohm";
