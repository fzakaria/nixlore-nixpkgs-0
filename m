From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] python3Packages.azure-mgmt-containerregistry: 15.1.0b1 -> 15.1.0b3
Date: Tue, 06 Oct 2026 09:05:07 +0000
Message-ID: <570816.patch.fc37c675fc47@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/fc37c675fc471e4b54ae1ae3f6b2c0c505a0f370
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/azure-mgmt-containerregistry/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix b/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
index 8ce07c127685..70fe0a219fb7 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-containerregistry";
-  version = "15.1.0b1";
+  version = "15.1.0b3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_containerregistry";
     inherit version;
-    hash = "sha256-h7sN4yuZ4aSTqlLUz083PvDaFoHdjmmhH4dhvpNAkLE=";
+    hash = "sha256-G+0gQPPBXGk/5rStcCxdXWCPnAU3G6XR8cb8LkZNW58=";
   };
 
   build-system = [ setuptools ];
