From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.mypy-boto3-lakeformation: 1.44.7 -> 1.44.16
Date: Wed, 02 Dec 2026 07:59:03 +0000
Message-ID: <596471.patch.dfbf9b8b33bd@nixpkgs.nixlore.dev>
In-Reply-To: <596471@nixpkgs.nixlore.dev>
References: <596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596471/commits/dfbf9b8b33bd442d7726b431ada9b45d731bb5b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 77261c545ad7..3066ea610a45 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -762,8 +762,8 @@ in
       "sha256-q+hkT2/GaD7JdzDaVBc67zqeMCYPC07Az3X4BcL8S8c=";
 
   mypy-boto3-lakeformation =
-    buildMypyBoto3Package "lakeformation" "1.44.7"
-      "sha256-IytP+f9XtuPCNPro23hL+6ecgpTv2Jk/plZS3dm6DUo=";
+    buildMypyBoto3Package "lakeformation" "1.44.16"
+      "sha256-t/vtn0eeQUYkb4mbZdPFsa7E5ke67gv46dxsvZahqVc=";
 
   mypy-boto3-lambda =
     buildMypyBoto3Package "lambda" "1.44.7"
