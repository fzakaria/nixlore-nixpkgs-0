From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-network: 30.2.0 -> 33.1.0
Date: Sun, 22 Nov 2026 10:46:05 +0000
Message-ID: <591691.patch.37052b7b0187@nixpkgs.nixlore.dev>
In-Reply-To: <591691@nixpkgs.nixlore.dev>
References: <591691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591691/commits/37052b7b0187e29ecb1599a813552aa2bf8930f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-network_33.1.0/sdk/network/azure-mgmt-network/CHANGELOG.md
---
 .../development/python-modules/azure-mgmt-network/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-network/default.nix b/pkgs/development/python-modules/azure-mgmt-network/default.nix
index 30a3d2c662bd..92ea18126473 100644
--- a/pkgs/development/python-modules/azure-mgmt-network/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-network/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-network";
-  version = "30.2.0";
+  version = "33.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_network";
     inherit (finalAttrs) version;
-    hash = "sha256-mxfCWeY0SAiqqAo0u8SxPxa8ARhd2dsTfqoK4mZkhho=";
+    hash = "sha256-ykTpWWflML2sMv99fmR2yE6FIiXlquFI7vJpTzT5cQs=";
   };
 
   build-system = [ setuptools ];
