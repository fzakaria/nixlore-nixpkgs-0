From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-vector-stores-faiss: 0.7.0 -> 0.8.0
Date: Wed, 18 Nov 2026 22:51:37 +0000
Message-ID: <590138.patch.a7ed5b8a41e3@nixpkgs.nixlore.dev>
In-Reply-To: <590138@nixpkgs.nixlore.dev>
References: <590138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590138/commits/a7ed5b8a41e367420dbbdd02de77493afbc18533
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-faiss/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
index 462016785e7d..ceba88549809 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-vector-stores-faiss";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_vector_stores_faiss";
     inherit (finalAttrs) version;
-    hash = "sha256-ZTHrDeP72ogqFuRCvu7tWQIJxf16CfLPI1l32U6X/WM=";
+    hash = "sha256-lJAPgkHHdDq/sEAHNJZ0ZeBQOgQxRcq0p1oetK8Ko/o=";
   };
 
   build-system = [ hatchling ];
