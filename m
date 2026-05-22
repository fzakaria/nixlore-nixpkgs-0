From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-jwt-extended: 4.7.1 -> 4.7.4
Date: Fri, 22 May 2026 07:12:27 +0000
Message-ID: <522934.patch.2574008f501b@nixpkgs.nixlore.dev>
In-Reply-To: <522934@nixpkgs.nixlore.dev>
References: <522934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522934/commits/2574008f501b22a760a091f15dc5a25c6150951a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-jwt-extended/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-jwt-extended/default.nix b/pkgs/development/python-modules/flask-jwt-extended/default.nix
index a902b8e0c3b8..4fffd13392d3 100644
--- a/pkgs/development/python-modules/flask-jwt-extended/default.nix
+++ b/pkgs/development/python-modules/flask-jwt-extended/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "flask-jwt-extended";
-  version = "4.7.1";
+  version = "4.7.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_jwt_extended";
     inherit version;
-    hash = "sha256-gIXWdXUFtvMpGiY4yE0gfo8K0N5mLR9Gqi935ligyXY=";
+    hash = "sha256-eP0PRgMX+s86AISmRX/68vHdqe771Xb5TOo1sOrdVTE=";
   };
 
   build-system = [ setuptools ];
