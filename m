From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-node-parser-docling: 0.4.2 -> 0.6.0
Date: Wed, 09 Sep 2026 19:29:48 +0000
Message-ID: <561706.patch.6980009b48c8@nixpkgs.nixlore.dev>
In-Reply-To: <561706@nixpkgs.nixlore.dev>
References: <561706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561706/commits/6980009b48c8e4e6ce7fb475c2af31afa8eee537
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-node-parser-docling/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
index f12acad69449..c2ff3f8015d4 100644
--- a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
+++ b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "llama-index-node-parser-docling";
-  version = "0.4.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_node_parser_docling";
     inherit version;
-    hash = "sha256-CxrHPdNq+7bVfwEbtKzStiqXRGXlOChoeN0ADIjZ7kE=";
+    hash = "sha256-OOydqIQnD3prz+MLP0ON97ozXc45wtkKWYqQmbpLgMI=";
   };
 
   build-system = [ hatchling ];
