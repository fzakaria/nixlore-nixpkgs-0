From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-resource-deploymentstacks: 1.0.0b1 -> 1.0.0
Date: Fri, 13 Feb 2026 06:02:27 +0000
Message-ID: <490015.patch.f213a2fd20a9@nixpkgs.nixlore.dev>
In-Reply-To: <490015@nixpkgs.nixlore.dev>
References: <490015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490015/commits/f213a2fd20a9085f0178cc2c52ad6137e65fdc59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-resource-deploymentstacks/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix
index 6ce95141dceb..4da8dd3b756c 100644
--- a/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-resource-deploymentstacks/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-resource-deploymentstacks";
-  version = "1.0.0b1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_resource_deploymentstacks";
     inherit version;
-    hash = "sha256-Sbh25FwPW6uI7EfXxW6Ps0+9/P5bgxo6KiHoF/PZcy4=";
+    hash = "sha256-gI3N1xc36cpOfLhLxip079VFe2ptsOVgfNNshv1YLcc=";
   };
 
   build-system = [ setuptools ];
