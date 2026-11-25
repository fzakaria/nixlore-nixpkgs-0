From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-iothub: 4.0.0 -> 5.0.0
Date: Wed, 25 Nov 2026 23:03:34 +0000
Message-ID: <593333.patch.9da519352730@nixpkgs.nixlore.dev>
In-Reply-To: <593333@nixpkgs.nixlore.dev>
References: <593333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593333/commits/9da519352730f0fecd4245d6c5dcb2701b255256
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-mgmt-iothub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-iothub/default.nix b/pkgs/development/python-modules/azure-mgmt-iothub/default.nix
index 1f8119d6ccaf..6c7dab57531f 100644
--- a/pkgs/development/python-modules/azure-mgmt-iothub/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-iothub/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-iothub";
-  version = "4.0.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_iothub";
     inherit version;
-    hash = "sha256-B/Jb1vZzdLqxfMEZL5+SGzUONWAlHxkGnmZlg1Qe1Ng=";
+    hash = "sha256-WPLCSTjBlbMsBaKaOKw64WH01Le6aI4Pd1JfooXKJds=";
   };
 
   build-system = [ setuptools ];
