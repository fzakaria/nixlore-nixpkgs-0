From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygtrie: 2.5.0 -> 2.6.2
Date: Tue, 01 Sep 2026 12:24:05 +0000
Message-ID: <558777.patch.8d2200d7b466@nixpkgs.nixlore.dev>
In-Reply-To: <558777@nixpkgs.nixlore.dev>
References: <558777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558777/commits/8d2200d7b46646dab2350f1126c267c31da3a6bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygtrie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygtrie/default.nix b/pkgs/development/python-modules/pygtrie/default.nix
index 45b8e3d68d91..e017e00e1b41 100644
--- a/pkgs/development/python-modules/pygtrie/default.nix
+++ b/pkgs/development/python-modules/pygtrie/default.nix
@@ -7,7 +7,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pygtrie";
-  version = "2.5.0";
+  version = "2.6.2";
 
   pyproject = true;
   __structuredAttrs = true;
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "pygtrie";
     inherit (finalAttrs) version;
-    hash = "sha256-IDUUrYJutAPasdLi3dA04NFTS75NvgITuwWT9mvrpOI=";
+    hash = "sha256-h5JkWXdD71K/gPLf8IU2QIjAhIriJUTbldrSv1LgZHE=";
   };
 
   build-system = [ setuptools ];
