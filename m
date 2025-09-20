From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-node-parser-docling: 0.4.0 -> 0.4.1
Date: Sat, 20 Sep 2025 03:44:27 +0000
Message-ID: <444516.patch.2851c728eef3@nixpkgs.nixlore.dev>
In-Reply-To: <444516@nixpkgs.nixlore.dev>
References: <444516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444516/commits/2851c728eef384241611abbc7e8136ae17603233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-node-parser-docling/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
index 8d6b4774997e..96d199750176 100644
--- a/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
+++ b/pkgs/development/python-modules/llama-index-node-parser-docling/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "llama-index-node-parser-docling";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_node_parser_docling";
     inherit version;
-    hash = "sha256-3D2X5sKAaweJG5w5qVeCEMgvKPZVUdI4/GsSwB9zfQ4=";
+    hash = "sha256-1Nauru9zoHaUvDiAQ2ZPwGXjwLQj2ztBaCpEHsr3YfM=";
   };
 
   build-system = [ hatchling ];
