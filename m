From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.mypy-boto3-dlm: 1.44.0 -> 1.44.16
Date: Wed, 02 Dec 2026 07:59:00 +0000
Message-ID: <596471.patch.9f626dc2ec7e@nixpkgs.nixlore.dev>
In-Reply-To: <596471@nixpkgs.nixlore.dev>
References: <596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596471/commits/9f626dc2ec7eba0765550bfde170c37a59036366
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 948f8d69922d..939088b93717 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -407,8 +407,8 @@ in
       "sha256-u6i3fJH4Yrq184pZaSu0yTmMoX/M1klPvAcU0JKalFQ=";
 
   mypy-boto3-dlm =
-    buildMypyBoto3Package "dlm" "1.44.0"
-      "sha256-2P9ZsVJFrQpzvA1sgXrN9BGsxlZhJX/ipvRqfg2zdXI=";
+    buildMypyBoto3Package "dlm" "1.44.16"
+      "sha256-AyDc0xk2NdwLVMrmIC/sXMBhzkwB6p8iwaGNjwQAolA=";
 
   mypy-boto3-dms =
     buildMypyBoto3Package "dms" "1.44.0"
