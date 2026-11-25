From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.azure-mgmt-compute: 37.2.0 -> 39.0.0
Date: Wed, 25 Nov 2026 15:41:16 +0000
Message-ID: <593138.patch.b8cffa3b58f5@nixpkgs.nixlore.dev>
In-Reply-To: <593138@nixpkgs.nixlore.dev>
References: <593138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593138/commits/b8cffa3b58f529e58ac7e6598cf7a823fcea625a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-compute_39.0.0/sdk/compute/azure-mgmt-compute/CHANGELOG.md
---
 .../development/python-modules/azure-mgmt-compute/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-compute/default.nix b/pkgs/development/python-modules/azure-mgmt-compute/default.nix
index 6b90b415ef5e..4a73702c2a6f 100644
--- a/pkgs/development/python-modules/azure-mgmt-compute/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-compute/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-compute";
-  version = "37.2.0";
+  version = "39.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_compute";
     inherit version;
-    hash = "sha256-I0mdTVrSsr9ApMWd8mhMxMnO8PlnKk6EK7mhz2ti9ig=";
+    hash = "sha256-AYfdAor8urh9Q1SYzRafnlT7tXwIeFvNWQCKmgEoYfo=";
   };
 
   build-system = [ setuptools ];
