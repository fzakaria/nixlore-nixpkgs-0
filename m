From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-node-parser-docling: 0.4.1 -> 0.4.2
Date: Tue, 09 Dec 2025 09:59:03 +0000
Message-ID: <469250.patch.50b141b970d2@nixpkgs.nixlore.dev>
In-Reply-To: <469250@nixpkgs.nixlore.dev>
References: <469250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469250/commits/50b141b970d2d2ef2e567990f679fe04022fa7a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-node-parser-docling/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
index 96d199750176..f12acad69449 100644
--- a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
+++ b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "llama-index-node-parser-docling";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_node_parser_docling";
     inherit version;
-    hash = "sha256-1Nauru9zoHaUvDiAQ2ZPwGXjwLQj2ztBaCpEHsr3YfM=";
+    hash = "sha256-CxrHPdNq+7bVfwEbtKzStiqXRGXlOChoeN0ADIjZ7kE=";
   };
 
   build-system = [ hatchling ];
