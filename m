From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-resource-deployments: 1.0.0b1 -> 1.0.0b2
Date: Wed, 27 May 2026 13:26:10 +0000
Message-ID: <524843.patch.c10e868a28a9@nixpkgs.nixlore.dev>
In-Reply-To: <524843@nixpkgs.nixlore.dev>
References: <524843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524843/commits/c10e868a28a9e06fba753fe13f05aa685aba1b05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-resource-deployments/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix
index 27dec75acb88..77c8e0cc6f95 100644
--- a/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-resource-deployments/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-resource-deployments";
-  version = "1.0.0b1";
+  version = "1.0.0b2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_resource_deployments";
     inherit version;
-    hash = "sha256-c1m0JliCbn5/8T5tuwxJDpX8yV28oiTSuFz3GtdTXx0=";
+    hash = "sha256-RVBRTFK4uwZH213SRLSUs0gl0cV8CRph0RZOGQQOw+I=";
   };
 
   build-system = [ setuptools ];
