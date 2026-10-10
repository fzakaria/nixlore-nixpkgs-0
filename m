From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.azure-keyvault-administration: 4.8.0b2 -> 4.7.2
Date: Sat, 10 Oct 2026 11:37:32 +0000
Message-ID: <572459.patch.add03ed71c4d@nixpkgs.nixlore.dev>
In-Reply-To: <572459@nixpkgs.nixlore.dev>
References: <572459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572459/commits/add03ed71c4d75abe9656095f8fb147dccef186d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-keyvault-administration_4.7.2/sdk/keyvault/azure-keyvault-administration/CHANGELOG.md
---
 .../python-modules/azure-keyvault-administration/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-administration/default.nix b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
index aad5427da3e3..780fed4fd5ea 100644
--- a/pkgs/development/python-modules/azure-keyvault-administration/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-administration";
-  version = "4.8.0b2";
+  version = "4.7.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_keyvault_administration";
     inherit version;
-    hash = "sha256-vpR+m+p8EnB8m5Xj0X2Ky/hnJ7bo5Pd85pj//qhGZ1g=";
+    hash = "sha256-20AEREjtkBxLBHVVN80hZ9QINzdrzSJ3E5+2iB1AdHw=";
   };
 
   nativeBuildInputs = [ setuptools ];
