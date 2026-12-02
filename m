From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mypy-boto3-mgn: 1.44.5 -> 1.44.16
Date: Wed, 02 Dec 2026 07:59:04 +0000
Message-ID: <596471.patch.04c2a040262b@nixpkgs.nixlore.dev>
In-Reply-To: <596471@nixpkgs.nixlore.dev>
References: <596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596471/commits/04c2a040262b08b3992f776d5484ac3095a440e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3066ea610a45..9324e6e70699 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -906,8 +906,8 @@ in
       "sha256-2zp2/RULK6mjOSyjmDinxsmKCDCS4tb0lOoMHWwXp24=";
 
   mypy-boto3-mgn =
-    buildMypyBoto3Package "mgn" "1.44.5"
-      "sha256-4yqNCD1cGRbQx8L/YCF95CccXi1gqUzAzTG/gDc+YEA=";
+    buildMypyBoto3Package "mgn" "1.44.16"
+      "sha256-UBxisSP0zD84RTN+DcJZB5Ze1glxjZ2t6nLjySbXYf8=";
 
   mypy-boto3-migration-hub-refactor-spaces =
     buildMypyBoto3Package "migration-hub-refactor-spaces" "1.44.0"
