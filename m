From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-postgresqlflexibleservers: 3.0.0b1 -> 3.0.0
Date: Tue, 10 Mar 2026 15:17:44 +0000
Message-ID: <498561.patch.6983cadc268e@nixpkgs.nixlore.dev>
In-Reply-To: <498561@nixpkgs.nixlore.dev>
References: <498561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498561/commits/6983cadc268e4b623ce98bcbbf8f8b968b6c0e53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-postgresqlflexibleservers/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-postgresqlflexibleservers/default.nix b/pkgs/development/python-modules/azure-mgmt-postgresqlflexibleservers/default.nix
index 33e545a1d328..fdfeecd40be3 100644
--- a/pkgs/development/python-modules/azure-mgmt-postgresqlflexibleservers/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-postgresqlflexibleservers/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-postgresqlflexibleservers";
-  version = "3.0.0b1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_postgresqlflexibleservers";
     inherit version;
-    hash = "sha256-Vo1/vuxAAgVznCppDZCTygNFAMl5uopc3QbiEeFbLv8=";
+    hash = "sha256-U9tpQlPhB3xBknvK6WYuTn4E8EWA3e67w3mZ2/LyjdY=";
   };
 
   build-system = [
