From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libipld: 3.5.0 -> 4.0.0
Date: Fri, 27 Nov 2026 14:50:28 +0000
Message-ID: <594210.patch.e682e1db4f17@nixpkgs.nixlore.dev>
In-Reply-To: <594210@nixpkgs.nixlore.dev>
References: <594210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594210/commits/e682e1db4f17d0d550bf8eb778b1958935f14dd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libipld/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index c2cc0a5e2227..e3b0961567b6 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -17,18 +17,18 @@
 
 buildPythonPackage rec {
   pname = "libipld";
-  version = "3.5.0";
+  version = "4.0.0";
   pyproject = true;
 
   # use pypi, GitHub does not include Cargo.lock
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-R+Q+c4/PPMmy5X7aIK9S+P2wRCWx+mmrvXY4ZuzkFds=";
+    hash = "sha256-1CCVEHSDp8Aw8JObk0QgARvKzS5c0ARLIJ/ftkyCCo0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-phMm+booPgTNoE3kBl3WYCnVbUUo009pEE3REEXY+Zw=";
+    hash = "sha256-X4IcMv/oi7UzH9Q//Rm0jOKWPJDs5Ve2ViE/aa6dU+g=";
   };
 
   build-system = [
