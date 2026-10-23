From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libipld: 3.4.1 -> 3.5.0
Date: Fri, 23 Oct 2026 01:54:34 +0000
Message-ID: <577618.patch.1e99b2c5b0f6@nixpkgs.nixlore.dev>
In-Reply-To: <577618@nixpkgs.nixlore.dev>
References: <577618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577618/commits/1e99b2c5b0f67f4493c76ae26b7f45ce73c6d135
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libipld/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index c4a0c6545a0d..c2cc0a5e2227 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -17,18 +17,18 @@
 
 buildPythonPackage rec {
   pname = "libipld";
-  version = "3.4.1";
+  version = "3.5.0";
   pyproject = true;
 
   # use pypi, GitHub does not include Cargo.lock
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XTT8j5DJVDIPyn/vEg5f6a9Y+2dP9yNfJ4cDZN5sEG8=";
+    hash = "sha256-R+Q+c4/PPMmy5X7aIK9S+P2wRCWx+mmrvXY4ZuzkFds=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-8DYIiX/lFGYz/4+vWgoYTsV5L3O7rulof6UomrulbeM=";
+    hash = "sha256-phMm+booPgTNoE3kBl3WYCnVbUUo009pEE3REEXY+Zw=";
   };
 
   build-system = [
