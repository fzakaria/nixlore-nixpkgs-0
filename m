From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-workflows: 2.26.0 -> 2.26.1
Date: Sat, 24 Oct 2026 22:47:09 +0000
Message-ID: <578554.patch.27ab3442ea42@nixpkgs.nixlore.dev>
In-Reply-To: <578554@nixpkgs.nixlore.dev>
References: <578554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578554/commits/27ab3442ea421bb30deb58dafd814819a9e13a88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-workflows/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-workflows/default.nix b/pkgs/development/python-modules/llama-index-workflows/default.nix
index 66155789fb62..06229e74a645 100644
--- a/pkgs/development/python-modules/llama-index-workflows/default.nix
+++ b/pkgs/development/python-modules/llama-index-workflows/default.nix
@@ -1,22 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  eval-type-backport,
   fetchPypi,
-  uv-build,
   llama-index-instrumentation,
   pydantic,
+  typing-extensions,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-workflows";
-  version = "2.26.0";
+  version = "2.26.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_workflows";
     inherit (finalAttrs) version;
-    hash = "sha256-GqaFtnisu9CgGiLk1zrs03TNEvkjzxLqg8UmT2i6+hY=";
+    hash = "sha256-vSq9fDcwwXki//e6T2MCcn0YdHGIcPv2FXBb89c2G4c=";
   };
 
   postPatch = ''
@@ -27,9 +27,9 @@ buildPythonPackage (finalAttrs: {
   build-system = [ uv-build ];
 
   dependencies = [
-    eval-type-backport
     llama-index-instrumentation
     pydantic
+    typing-extensions
   ];
 
   pythonImportsCheck = [ "workflows" ];
