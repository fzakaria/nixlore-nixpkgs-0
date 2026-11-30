From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.mypy-boto3-ec2: 1.44.8 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:29 +0000
Message-ID: <595438.patch.2ec6fb0825bf@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/2ec6fb0825bf3d08ad0ebd74174222770cf02991
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 20028c81c45f..d4a8e2552ae6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-8bU5bePN3fhzl37c+bCBBST10W5YVatCle+ckcXV74I=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.44.8"
-      "sha256-fs75/2pYg492y+5vLSiZffCbwrEowFptp/9n0LQ1VH4=";
+    buildMypyBoto3Package "ec2" "1.44.14"
+      "sha256-nbxu7zZWfz9pLsQ5CU1AYFpYGHZeGyNqVOqiaKh9xGw=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.44.0"
