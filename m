From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mlflow: 3.11.1 -> 3.12.0
Date: Fri, 15 May 2026 17:27:03 +0000
Message-ID: <520564.patch.7351486ef863@nixpkgs.nixlore.dev>
In-Reply-To: <520564@nixpkgs.nixlore.dev>
References: <520564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520564/commits/7351486ef8634cdca62afadd28b0f754fb65bc98
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlflow/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index ab2ec4d63315..b8f2f3bf3e70 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -39,6 +39,7 @@
   scipy,
   shap,
   skops,
+  starlette,
   sqlalchemy,
   sqlparse,
   uvicorn,
@@ -46,7 +47,7 @@
 
 buildPythonPackage rec {
   pname = "mlflow";
-  version = "3.11.1";
+  version = "3.12.0";
   format = "wheel";
 
   src = fetchPypi {
@@ -55,7 +56,7 @@ buildPythonPackage rec {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-j2vxI4rAT5dmTCKd1IA4DFwlSni9s8DkM+OgOXUIsa8=";
+    hash = "sha256-4cKO1MSFV8xSx2bxfxylgmdT3fJB1D8w+ZxF9+prPOA=";
   };
 
   # Nix-wrapped python populates sys.path via NIX_PYTHONPATH/site hooks,
@@ -110,6 +111,7 @@ buildPythonPackage rec {
     scipy
     shap
     skops
+    starlette
     sqlalchemy
     sqlparse
     uvicorn
