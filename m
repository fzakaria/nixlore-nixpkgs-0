From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.vector: remove unused and broken dask-awkward test dependency
Date: Mon, 15 Dec 2025 21:18:46 +0000
Message-ID: <471154.patch.647a37f5f059@nixpkgs.nixlore.dev>
In-Reply-To: <471154@nixpkgs.nixlore.dev>
References: <471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471154/commits/647a37f5f0596f31b0c04480607dae4f5ce9436d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vector/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
index 0f40dea6fa58..f051f65393ff 100644
--- a/pkgs/development/python-modules/vector/default.nix
+++ b/pkgs/development/python-modules/vector/default.nix
@@ -14,7 +14,6 @@
 
   # tests
   awkward,
-  dask-awkward,
   notebook,
   numba,
   papermill,
@@ -32,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scikit-hep";
     repo = "vector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qQesB6xYzAHMEmscdzoBLJqj36NLd5K1EaPLJlkSFOU=";
+    hash = "sha256-hHoJ8GFauswG5XCsQ4+pDbVPJvzuSz6eGx8ykUUegWk=";
   };
 
   build-system = [
@@ -47,7 +46,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     awkward
-    dask-awkward
     notebook
     numba
     papermill
