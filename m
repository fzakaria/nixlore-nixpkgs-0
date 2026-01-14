From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.azure-mgmt-msi: 7.0.0 -> 7.1.0
Date: Wed, 14 Jan 2026 10:46:03 +0000
Message-ID: <479998.patch.528fa5c3cedf@nixpkgs.nixlore.dev>
In-Reply-To: <479998@nixpkgs.nixlore.dev>
References: <479998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479998/commits/528fa5c3cedfaa152f5b1dac3b3ddf0407300de3
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../development/python-modules/azure-mgmt-msi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-msi/default.nix b/pkgs/development/python-modules/azure-mgmt-msi/default.nix
index 16d80db8e5ae..9ef4eca13ba4 100644
--- a/pkgs/development/python-modules/azure-mgmt-msi/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-msi/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-msi";
-  version = "7.0.0";
+  version = "7.1.0";
 
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
-    extension = "zip";
-    hash = "sha256-ctRsmmJ4PsTqthm+nRt4/+u9qhZNQG/TA/FjA/NyVrI=";
+    pname = "azure_mgmt_msi";
+    inherit version;
+    hash = "sha256-GgGgifH2bLDUsohmA9W6QV82Dv8L5vaFc37N1Zx4Ils=";
   };
 
   propagatedBuildInputs = [
