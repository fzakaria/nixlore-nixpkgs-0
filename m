From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] python312Packages.mypy-boto3-redshift-data: 1.41.0 -> 1.41.1
Date: Fri, 21 Nov 2025 15:54:25 +0000
Message-ID: <463790.patch.229489ebd889@nixpkgs.nixlore.dev>
In-Reply-To: <463790@nixpkgs.nixlore.dev>
References: <463790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463790/commits/229489ebd889efa21b590c771977c03baecd9eb3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0fab23bb646f..0f8fe5870a5b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1097,8 +1097,8 @@ in
       "sha256-KedvA/5nwKm8XQu+dd+5wHd7+3TF6KFufBWdxSyFswM=";
 
   mypy-boto3-redshift-data =
-    buildMypyBoto3Package "redshift-data" "1.41.0"
-      "sha256-lODk0m+u2BqZbdyoCVcBVE7JGC7Jh+dYZPFQtRKH2/g=";
+    buildMypyBoto3Package "redshift-data" "1.41.1"
+      "sha256-TyG0MmalnHdViX428FiumY+oy6UohOhtxkF8BMWDGMo=";
 
   mypy-boto3-redshift-serverless =
     buildMypyBoto3Package "redshift-serverless" "1.41.0"
