From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-servicebus: 7.14.3 -> 7.15.0
Date: Tue, 10 Nov 2026 18:06:40 +0000
Message-ID: <586301.patch.ea6a06af4e6a@nixpkgs.nixlore.dev>
In-Reply-To: <586301@nixpkgs.nixlore.dev>
References: <586301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586301/commits/ea6a06af4e6ab91062b431a5534c285ed02a3f92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-servicebus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-servicebus/default.nix b/pkgs/development/python-modules/azure-servicebus/default.nix
index 7ba146a0732d..74daf3c9ab2c 100644
--- a/pkgs/development/python-modules/azure-servicebus/default.nix
+++ b/pkgs/development/python-modules/azure-servicebus/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-servicebus";
-  version = "7.14.3";
+  version = "7.15.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_servicebus";
     inherit version;
-    hash = "sha256-cKYzhFV67AvucndA57Jd7Snp5wG3dhF2RXf9dAI4lAI=";
+    hash = "sha256-Ysc/PZ77rwCJo3Wtxe+ZL/5tfQsSGLhGImWqMK01LD4=";
   };
 
   build-system = [ setuptools ];
