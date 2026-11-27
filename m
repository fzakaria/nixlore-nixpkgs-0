From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.llama-index-vector-stores-postgres: 0.9.0 -> 0.10.0
Date: Fri, 27 Nov 2026 00:39:15 +0000
Message-ID: <593924.patch.aacbc63cf01e@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924/commits/aacbc63cf01eaf43e45e844d53c322ea74711d01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-postgres/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
index 92415af4fd24..b4e8b012d72f 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-postgres/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-vector-stores-postgres";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_vector_stores_postgres";
     inherit (finalAttrs) version;
-    hash = "sha256-iTz6uyAXxKf3jYCTVF7VXou5HRqY9xyr8Za8nnAxgF0=";
+    hash = "sha256-4vNALIDQ2EO4nsP9b6yME706HsyfhyA3Z4zgr422hOI=";
   };
 
   pythonRemoveDeps = [ "psycopg2-binary" ];
