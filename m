From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-managementgroups: 1.1.0 -> 2.0.0
Date: Thu, 02 Jul 2026 03:48:57 +0000
Message-ID: <537654.patch.f4cf176b4685@nixpkgs.nixlore.dev>
In-Reply-To: <537654@nixpkgs.nixlore.dev>
References: <537654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537654/commits/f4cf176b4685e7ff8a6c06e0bb3b0f0e5d207895
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-managementgroups/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix b/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix
index 06b21e33ade7..4d41a6f3da46 100644
--- a/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-managementgroups";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_managementgroups";
     inherit (finalAttrs) version;
-    hash = "sha256-5hmbrxGIkLor2jXdqDqIhhwLG77xJjEbIOwS7tloGVE=";
+    hash = "sha256-AtAI+t/XYQsccFnjw6ijPe2u9LZUdJuBl4tDe68mTx0=";
   };
 
   build-system = [ setuptools ];
