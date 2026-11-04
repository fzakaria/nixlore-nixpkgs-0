From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apispec: 6.10.0 -> 6.10.1
Date: Wed, 04 Nov 2026 16:36:06 +0000
Message-ID: <583227.patch.3d06f081c4d2@nixpkgs.nixlore.dev>
In-Reply-To: <583227@nixpkgs.nixlore.dev>
References: <583227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583227/commits/3d06f081c4d2ead650c88379a98314a8e772d8df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apispec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apispec/default.nix b/pkgs/development/python-modules/apispec/default.nix
index 4c81029244ee..664c064741a7 100644
--- a/pkgs/development/python-modules/apispec/default.nix
+++ b/pkgs/development/python-modules/apispec/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "apispec";
-  version = "6.10.0";
+  version = "6.10.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CoiFVc1KpftxdgQb4VaEFU/YlhBV4WcucDq/c36HYb8=";
+    hash = "sha256-RolssMqyO06FPlKFKJN3GXOfg2NYgyu4YQ7dFNsdnAE=";
   };
 
   build-system = [ flit-core ];
