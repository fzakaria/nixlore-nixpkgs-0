From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.llama-index-readers-s3: 0.5.1 -> 0.6.1
Date: Mon, 06 Apr 2026 18:38:37 +0000
Message-ID: <507341.patch.ef169d9c72d0@nixpkgs.nixlore.dev>
In-Reply-To: <507341@nixpkgs.nixlore.dev>
References: <507341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507341/commits/ef169d9c72d0d1aa0b5b584f5dab2d7ab2bafc99
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-readers-s3/default.nix       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-readers-s3/default.nix b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
index 31be800e447f..0bb70b56c861 100644
--- a/pkgs/development/python-modules/llama-index-readers-s3/default.nix
+++ b/pkgs/development/python-modules/llama-index-readers-s3/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   llama-index-core,
+  llama-index-embeddings-openai,
   llama-index-readers-file,
   hatchling,
   s3fs,
@@ -10,19 +11,20 @@
 
 buildPythonPackage rec {
   pname = "llama-index-readers-s3";
-  version = "0.5.1";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_readers_s3";
     inherit version;
-    hash = "sha256-Ye+B4lcwdeaAisaIZH98X2n7FA7n9/gkVVNRN1uihys=";
+    hash = "sha256-cK5XmH4F0TZt6IMJvAnmEs7UWkekrrbEAIvd/CE33xw=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     llama-index-core
+    llama-index-embeddings-openai
     llama-index-readers-file
     s3fs
   ];
