From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.azure-keyvault-keys: 4.11.1 -> 4.11.3
Date: Sat, 10 Oct 2026 11:37:28 +0000
Message-ID: <572459.patch.7d61568508ec@nixpkgs.nixlore.dev>
In-Reply-To: <572459@nixpkgs.nixlore.dev>
References: <572459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572459/commits/7d61568508ec41a19e1fccbe0deb234099156c76
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/tree/azure-keyvault-keys_4.11.3/sdk/keyvault/azure-keyvault-keys
---
 .../python-modules/azure-keyvault-keys/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-keys/default.nix b/pkgs/development/python-modules/azure-keyvault-keys/default.nix
index a2b81026c863..1054fbd837b2 100644
--- a/pkgs/development/python-modules/azure-keyvault-keys/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-keys/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-keys";
-  version = "4.11.1";
+  version = "4.11.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_keyvault_keys";
     inherit version;
-    hash = "sha256-kMqjp7LI9rU8JH7BFc8cHa1/EHzDqp81r/SDi7zn5WI=";
+    hash = "sha256-q+JYpGk3q2mxSNGDIVAZL2owBXhFHWkwSgw74kuYgao=";
   };
 
   build-system = [ setuptools ];
