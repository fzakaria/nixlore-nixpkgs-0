From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-network: 33.1.0 -> 33.2.0
Date: Tue, 07 Jul 2026 04:12:41 +0000
Message-ID: <539144.patch.2a1dc6fbcf95@nixpkgs.nixlore.dev>
In-Reply-To: <539144@nixpkgs.nixlore.dev>
References: <539144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539144/commits/2a1dc6fbcf95adce217311652cd1ea40bcdf0326
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-network/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-network/default.nix b/pkgs/development/python-modules/azure-mgmt-network/default.nix
index 92ea18126473..3ba94c54e0b0 100644
--- a/pkgs/development/python-modules/azure-mgmt-network/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-network/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-network";
-  version = "33.1.0";
+  version = "33.2.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_network";
     inherit (finalAttrs) version;
-    hash = "sha256-ykTpWWflML2sMv99fmR2yE6FIiXlquFI7vJpTzT5cQs=";
+    hash = "sha256-8NVdAmhSF+tPAZvCxZVDEbsh2285/kms8H/WSTHGE4Q=";
   };
 
   build-system = [ setuptools ];
