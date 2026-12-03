From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.mypy-boto3-redshift-serverless: 1.44.14 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:20 +0000
Message-ID: <596949.patch.23a1eaa3dfff@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/23a1eaa3dfff7524c8ac9ec3306401219261b81d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5415667d78d6..4f04302857f2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1098,8 +1098,8 @@ in
       "sha256-Xv2IMNTewEKU+ORort8seIq9iaN1rGvoaRhWPEo34u0=";
 
   mypy-boto3-redshift-serverless =
-    buildMypyBoto3Package "redshift-serverless" "1.44.14"
-      "sha256-mrZE4dFqy16scGZ52m4OTJkSMTgmzVDdMeXA0FLNauU=";
+    buildMypyBoto3Package "redshift-serverless" "1.44.17"
+      "sha256-2J2Wr7etm4Dlu36AzCictxXfdsKaoEx/dKVpGAhTBFI=";
 
   mypy-boto3-rekognition =
     buildMypyBoto3Package "rekognition" "1.44.0"
