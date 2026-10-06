From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-resource-templatespecs: 1.0.0b1 -> 1.0.0
Date: Tue, 06 Oct 2026 02:16:28 +0000
Message-ID: <570712.patch.cf8aa3d0bbe2@nixpkgs.nixlore.dev>
In-Reply-To: <570712@nixpkgs.nixlore.dev>
References: <570712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570712/commits/cf8aa3d0bbe28cc01203bbcf8ace9e7e37b95012
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../azure-mgmt-resource-templatespecs/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix b/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix
index 62dedac6bf64..a11ac39a8b0d 100644
--- a/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-resource-templatespecs/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-resource-templatespecs";
-  version = "1.0.0b1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_resource_templatespecs";
     inherit version;
-    hash = "sha256-D55zmrQ9sq2HDq5d8bXEv6BQC76hxuWKpeLpw4X6y8U=";
+    hash = "sha256-+ww/QaNXvQCuGtvKvudPzHqqKlcAMQttqe//1Z6U6Sc=";
   };
 
   build-system = [ setuptools ];
