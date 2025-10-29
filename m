From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.azure-mgmt-recoveryservices: remove disabled
Date: Wed, 29 Oct 2025 19:58:07 +0000
Message-ID: <456806.patch.df32a381d4f9@nixpkgs.nixlore.dev>
In-Reply-To: <456806@nixpkgs.nixlore.dev>
References: <456806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456806/commits/df32a381d4f920101cf99fba018d73e1bea6a258
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the restriction for Python versions older than 3.11.
---
 .../python-modules/azure-mgmt-recoveryservices/default.nix     | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-recoveryservices/default.nix b/pkgs/development/python-modules/azure-mgmt-recoveryservices/default.nix
index 50f89268f30f..398d552dc286 100644
--- a/pkgs/development/python-modules/azure-mgmt-recoveryservices/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-recoveryservices/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchPypi,
   isodate,
-  pythonOlder,
   setuptools,
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "4.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchPypi {
     pname = "azure_mgmt_recoveryservices";
     inherit version;
