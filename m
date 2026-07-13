From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-domainregistration: 1.0.0b1 -> 1.0.0
Date: Mon, 13 Jul 2026 06:14:53 +0000
Message-ID: <541325.patch.bc048929d608@nixpkgs.nixlore.dev>
In-Reply-To: <541325@nixpkgs.nixlore.dev>
References: <541325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541325/commits/bc048929d6082ff354c7cd3855b25e409f3095b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-domainregistration/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix b/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
index 605ad5a8e97e..8ba6a9bac958 100644
--- a/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-domainregistration";
-  version = "1.0.0b1";
+  version = "1.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_domainregistration";
     inherit (finalAttrs) version;
-    hash = "sha256-9ayRrmCqmTY8yMLtrj/IIUb5xONb9SQoz8wvN29Wvy0=";
+    hash = "sha256-MEdWbc6xpTE+F0lEF1uVZ2y5p0BiwXdcctIbnl/OEk4=";
   };
 
   build-system = [
