From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.qdldl: update meta
Date: Sat, 20 Sep 2025 14:48:12 +0000
Message-ID: <444660.patch.25414e6a317c@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660/commits/25414e6a317c9a18576115318f85ca99d4dc0bff
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/development/python-modules/qdldl/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/qdldl/default.nix b/pkgs/development/python-modules/qdldl/default.nix
index e64e54f03eba..49e97e832b5c 100644
--- a/pkgs/development/python-modules/qdldl/default.nix
+++ b/pkgs/development/python-modules/qdldl/default.nix
@@ -52,11 +52,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "qdldl" ];
   nativeCheckInputs = [ pytestCheckHook ];
 
-  meta = with lib; {
-    description = "Free LDL factorization routine";
-    homepage = "https://github.com/oxfordcontrol/qdldl";
-    downloadPage = "https://github.com/oxfordcontrol/qdldl-python";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ drewrisinger ];
+  meta = {
+    description = "Python interface to the QDLDL";
+    homepage = "https://github.com/osqp/qdldl-python";
+    changelog = "https://github.com/osqp/qdldl-python/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drewrisinger ];
   };
 }
