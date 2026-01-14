From: "eli n chokeir" <ltpie12345+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-msi: 7.0.0 -> 7.1.0
Date: Wed, 14 Jan 2026 21:46:21 +0000
Message-ID: <480173.patch.e691ded92382@nixpkgs.nixlore.dev>
In-Reply-To: <480173@nixpkgs.nixlore.dev>
References: <480173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480173/commits/e691ded923823fb54e872c0d5865e4566486ecd7
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
