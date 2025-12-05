From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sagemaker-mlflow: fix version
Date: Fri, 05 Dec 2025 08:52:28 +0000
Message-ID: <468038.patch.65c3a72e977c@nixpkgs.nixlore.dev>
In-Reply-To: <468038@nixpkgs.nixlore.dev>
References: <468038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468038/commits/65c3a72e977cbd917a57a2dcf86ffc65ae785dc1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sagemaker-mlflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
index 8da11f1551e4..4cb6d51a5fdf 100644
--- a/pkgs/development/python-modules/sagemaker-mlflow/default.nix
+++ b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "sagemaker-mlflow";
-  version = ".0.2.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
