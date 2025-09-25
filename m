From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.llama-index-vector-stores-qdrant: remove disabled
Date: Thu, 25 Sep 2025 09:17:50 +0000
Message-ID: <445988.patch.89f53b48e8b4@nixpkgs.nixlore.dev>
In-Reply-To: <445988@nixpkgs.nixlore.dev>
References: <445988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445988/commits/89f53b48e8b440df180c5ac13df525c9e1a908c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-qdrant/default.nix               | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix
index 40b73580bfe7..988942c7c2e2 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix
@@ -5,7 +5,6 @@
   grpcio,
   hatchling,
   llama-index-core,
-  pythonOlder,
   qdrant-client,
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "llama_index_vector_stores_qdrant";
     inherit version;
