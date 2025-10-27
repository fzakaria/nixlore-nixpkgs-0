From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataprep-ml: 25.2.3.0 -> 0.0.26
Date: Mon, 27 Oct 2025 18:26:28 +0000
Message-ID: <456268.patch.7ee826d181f1@nixpkgs.nixlore.dev>
In-Reply-To: <456268@nixpkgs.nixlore.dev>
References: <456268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456268/commits/7ee826d181f19f5517f02b3e427038204b91a8da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataprep-ml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
index 1fef0c21b590..9e8d98404060 100644
--- a/pkgs/development/python-modules/dataprep-ml/default.nix
+++ b/pkgs/development/python-modules/dataprep-ml/default.nix
@@ -26,14 +26,14 @@ let
 in
 buildPythonPackage rec {
   pname = "dataprep-ml";
-  version = "25.2.3.0";
+  version = "0.0.26";
   pyproject = true;
 
   # using PyPI as github repo does not contain tags or release branches
   src = fetchPypi {
     pname = "dataprep_ml";
     inherit version;
-    hash = "sha256-pULqrPTxGtBLRsKCpSsP3a/QA0O5eXOP6BSI5TbCQWY=";
+    hash = "sha256-wdfAWJb32ws6mwDYSvMkU8PI36m/kDt+7pz9ZBpJQd4=";
   };
 
   pythonRelaxDeps = [
