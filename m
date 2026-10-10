From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.azure-keyvault-securitydomain: 1.0.0b1 -> 1.0.0b4
Date: Sat, 10 Oct 2026 11:37:30 +0000
Message-ID: <572459.patch.568fdd9cb77c@nixpkgs.nixlore.dev>
In-Reply-To: <572459@nixpkgs.nixlore.dev>
References: <572459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572459/commits/568fdd9cb77c5d3e6b15c05da67b51b1d1c99758
X-GitHub-Login: fabaff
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
