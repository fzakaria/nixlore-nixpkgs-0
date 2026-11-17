From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-vector-stores-google: 0.6.0 -> 0.7.0
Date: Tue, 17 Nov 2026 10:00:19 +0000
Message-ID: <589437.patch.45f4b90bf8e0@nixpkgs.nixlore.dev>
In-Reply-To: <589437@nixpkgs.nixlore.dev>
References: <589437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589437/commits/45f4b90bf8e0be08f8e339a57eba9c11f2af0e0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-google/default.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix
index abccba8819c3..bb94f3d148ec 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-google/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-vector-stores-google";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_vector_stores_google";
     inherit (finalAttrs) version;
-    hash = "sha256-bGxsNAE6tC0bOLfjzn3kY1Se17yh6c7jjk/sgyMPdck=";
+    hash = "sha256-v0H/POrVPVNDXuJXSVfCJ9KhjT2uMRKCYrceLJ3PdxI=";
   };
 
   pythonRelaxDeps = [ "google-generativeai" ];
