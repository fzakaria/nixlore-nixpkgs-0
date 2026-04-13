From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] python3Packages.azure-mgmt-containerregistry: 14.0.0 -> 15.1.0b1
Date: Mon, 13 Apr 2026 16:59:16 +0000
Message-ID: <509627.patch.9c47c8f02bee@nixpkgs.nixlore.dev>
In-Reply-To: <509627@nixpkgs.nixlore.dev>
References: <509627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509627/commits/9c47c8f02beee0c985c1d8e222cf5cc115535ad9
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amp-Thread-ID: https://ampcode.com/threads/T-019d87a4-1a3f-74c7-a2a7-5a95af00505c
Co-authored-by: Amp <amp@ampcode.com>

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/azure-mgmt-containerregistry/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix b/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
index 8341559b0847..8ce07c127685 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-containerregistry";
-  version = "14.0.0";
+  version = "15.1.0b1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_containerregistry";
     inherit version;
-    hash = "sha256-c4PxxVR7z/525BHt2CUNVcNM3fXvaATVh1wWPMpmxLU=";
+    hash = "sha256-h7sN4yuZ4aSTqlLUz083PvDaFoHdjmmhH4dhvpNAkLE=";
   };
 
   build-system = [ setuptools ];
