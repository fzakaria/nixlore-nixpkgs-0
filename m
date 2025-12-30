From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.caio: 0.9.22 -> 0.9.25
Date: Tue, 30 Dec 2025 07:13:21 +0000
Message-ID: <475243.patch.e38540e32d6a@nixpkgs.nixlore.dev>
In-Reply-To: <475243@nixpkgs.nixlore.dev>
References: <475243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475243/commits/e38540e32d6af584b2cdddf5e0ed7ca9a96b6903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index 0334a6490a25..a188c2aea5e3 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "caio";
-  version = "0.9.22";
+  version = "0.9.25";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "mosquito";
     repo = "caio";
     tag = version;
-    hash = "sha256-O86SLZ+8bzPYtvLnmY5gLPYLWvNaktQwIEQckJR15LI=";
+    hash = "sha256-uKQJWGYtBdpcfFD6yDKjIz0H0FEq4dmCP50sbVGYRGU=";
   };
 
   build-system = [ setuptools ];
