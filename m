From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-containerregistry: 15.1.0b3 -> 16.0.0
Date: Thu, 30 Apr 2026 22:35:26 +0000
Message-ID: <515218.patch.a98f634c9912@nixpkgs.nixlore.dev>
In-Reply-To: <515218@nixpkgs.nixlore.dev>
References: <515218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515218/commits/a98f634c99124421d0fa3437d1ef30b0cf384cb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-containerregistry/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix b/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
index 70fe0a219fb7..855747bb4558 100644
--- a/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-containerregistry/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-containerregistry";
-  version = "15.1.0b3";
+  version = "16.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_containerregistry";
     inherit version;
-    hash = "sha256-G+0gQPPBXGk/5rStcCxdXWCPnAU3G6XR8cb8LkZNW58=";
+    hash = "sha256-UpwE3rPONXXarR0OtDgVdqNQxMgSXELBd0Rq50RAY6o=";
   };
 
   build-system = [ setuptools ];
