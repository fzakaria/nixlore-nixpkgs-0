From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-appconfiguration: 1.10.0 -> 1.10.1
Date: Tue, 01 Dec 2026 03:33:56 +0000
Message-ID: <595929.patch.ce61f9f862b4@nixpkgs.nixlore.dev>
In-Reply-To: <595929@nixpkgs.nixlore.dev>
References: <595929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595929/commits/ce61f9f862b4f6e184feabfe9c890034a132b6d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-appconfiguration/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-appconfiguration/default.nix b/pkgs/development/python-modules/azure-appconfiguration/default.nix
index 7d669b184b6f..076e6ef45db1 100644
--- a/pkgs/development/python-modules/azure-appconfiguration/default.nix
+++ b/pkgs/development/python-modules/azure-appconfiguration/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "azure-appconfiguration";
-  version = "1.10.0";
+  version = "1.10.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_appconfiguration";
     inherit version;
-    hash = "sha256-Y+LY4kY8/UBbxaTa2HbAHpv7303D9u6O7HnWZRU4mdE=";
+    hash = "sha256-WTeJkrZ/roadVbOFPCC3AkWS8A0gSf7oUOaV/0dk5n0=";
   };
 
   build-system = [ setuptools ];
