From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-keyvault-administration: 4.8.0b2 -> 4.8.0
Date: Wed, 12 Aug 2026 11:01:49 +0000
Message-ID: <551821.patch.b626fa0a6f48@nixpkgs.nixlore.dev>
In-Reply-To: <551821@nixpkgs.nixlore.dev>
References: <551821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551821/commits/b626fa0a6f48929961290d8e69e43d72037c428d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-keyvault-administration/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-administration/default.nix b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
index aad5427da3e3..b5da644c2d67 100644
--- a/pkgs/development/python-modules/azure-keyvault-administration/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-administration/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-administration";
-  version = "4.8.0b2";
+  version = "4.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_keyvault_administration";
     inherit version;
-    hash = "sha256-vpR+m+p8EnB8m5Xj0X2Ky/hnJ7bo5Pd85pj//qhGZ1g=";
+    hash = "sha256-nfDQlIgCSDSQt8AgWV6u1c1N3xRwYGtler9jspFZGI4=";
   };
 
   nativeBuildInputs = [ setuptools ];
