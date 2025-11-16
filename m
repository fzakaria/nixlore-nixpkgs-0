From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.azure-mgmt-containerservice: remove disabled
Date: Sun, 16 Nov 2025 22:05:32 +0000
Message-ID: <462396.patch.f853317fce86@nixpkgs.nixlore.dev>
In-Reply-To: <462396@nixpkgs.nixlore.dev>
References: <462396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462396/commits/f853317fce86f63eddab00b8b2ea0c86c7525668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-containerservice/default.nix     | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
index e5123d881745..041a9c86c8c0 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerservice/default.nix
@@ -5,7 +5,6 @@
   fetchPypi,
   msrest,
   typing-extensions,
-  pythonOlder,
   setuptools,
 }:
 
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "40.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchPypi {
     pname = "azure_mgmt_containerservice";
     inherit version;
