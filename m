From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-keyvault-securitydomain: 1.0.0b1 -> 1.0.0b4
Date: Sat, 29 Aug 2026 10:13:00 +0000
Message-ID: <557656.patch.2d69f533c908@nixpkgs.nixlore.dev>
In-Reply-To: <557656@nixpkgs.nixlore.dev>
References: <557656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557656/commits/2d69f533c908f39b3dfa5466b8b64f71497c055b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-keyvault-securitydomain/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix b/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix
index 419a82400344..a08f43c5439a 100644
--- a/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault-securitydomain/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-keyvault-securitydomain";
-  version = "1.0.0b1";
+  version = "1.0.0b4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_keyvault_securitydomain";
     inherit version;
-    hash = "sha256-MpGhked4qUfkso7QEyeJKpOu3PjgoN1nTPEWyxEEN3Y=";
+    hash = "sha256-iGx9kJCZj4eIzF3D7Cepe97SM8w7awxKhXlGOJj+yvI=";
   };
 
   build-system = [
