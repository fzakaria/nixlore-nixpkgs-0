From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.azure-keyvault-secrets: 4.10.0 -> 4.11.3
Date: Sat, 10 Oct 2026 11:37:29 +0000
Message-ID: <572459.patch.fb75361ad436@nixpkgs.nixlore.dev>
In-Reply-To: <572459@nixpkgs.nixlore.dev>
References: <572459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572459/commits/fb75361ad4368cc48b5d202248b8e6a513fc5220
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/tree/azure-keyvault-secrets_4.11.3/sdk/keyvault/azure-keyvault-secrets
---
 .../python-modules/azure-keyvault-secrets/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-secrets/default.nix b/pkgs/development/python-modules/azure-keyvault-secrets/default.nix
index 189258e941b1..4f19d039bf8f 100644
--- a/pkgs/development/python-modules/azure-keyvault-secrets/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-secrets/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-secrets";
-  version = "4.10.0";
+  version = "4.11.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_keyvault_secrets";
     inherit version;
-    hash = "sha256-Zm+kKJL5zudJVj5VGpDwYENauHiXfJUmUXOoJG1UajY=";
+    hash = "sha256-GTujz5kSrndvsbpA0UeqPL/PXNpeDi4174++THjbEhc=";
   };
 
   nativeBuildInputs = [ setuptools ];
