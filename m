From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python312Packages.mypy-boto3-efs: 1.39.0 -> 1.40.0
Date: Fri, 01 Aug 2025 19:20:52 +0000
Message-ID: <430197.patch.c69721f20410@nixpkgs.nixlore.dev>
In-Reply-To: <430197@nixpkgs.nixlore.dev>
References: <430197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430197/commits/c69721f20410cfe9d00e703a1f94d970660255f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3621c1bfeb5f..cbb48e981726 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -466,8 +466,8 @@ rec {
       "sha256-f6FsEABh57bwQ+ffj4b0qds+7X5JGKyDRfuVR2W4J4A=";
 
   mypy-boto3-efs =
-    buildMypyBoto3Package "efs" "1.39.0"
-      "sha256-JV592g8Bf+nnxgGOvMyO5IRXbixchqoSle26fDhN5qM=";
+    buildMypyBoto3Package "efs" "1.40.0"
+      "sha256-DQZUI72cnRt4YwHMQivMdL4y9B9EN2H7dIMmybcX/Uk=";
 
   mypy-boto3-eks =
     buildMypyBoto3Package "eks" "1.39.0"
