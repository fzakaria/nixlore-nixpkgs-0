From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-vector-stores-faiss: 0.6.0 -> 0.7.0
Date: Tue, 01 Sep 2026 12:52:30 +0000
Message-ID: <558787.patch.c969e92e906a@nixpkgs.nixlore.dev>
In-Reply-To: <558787@nixpkgs.nixlore.dev>
References: <558787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558787/commits/c969e92e906a4e1fc3ec67ef73e31da31b88c8b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-faiss/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
index fdc0a13cfab1..462016785e7d 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-vector-stores-faiss";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_vector_stores_faiss";
     inherit (finalAttrs) version;
-    hash = "sha256-AL/rbLdXHg6FZWbLTxDIm0FbYQjxUdmtSO6cMdpWP14=";
+    hash = "sha256-ZTHrDeP72ogqFuRCvu7tWQIJxf16CfLPI1l32U6X/WM=";
   };
 
   build-system = [ hatchling ];
