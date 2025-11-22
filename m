From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] python312Packages.mypy-boto3-ecr: 1.41.0 -> 1.41.2
Date: Sat, 22 Nov 2025 12:34:54 +0000
Message-ID: <463983.patch.7b8ece0e8f9f@nixpkgs.nixlore.dev>
In-Reply-To: <463983@nixpkgs.nixlore.dev>
References: <463983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463983/commits/7b8ece0e8f9f0555669d27e0d33e91edfc43cde5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0c1f0d7fa76e..1e6514fc1eb1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -454,8 +454,8 @@ in
       "sha256-PXul6J8PEk8SK2lmMr/mAahpJQ6ZIWCheGGKs4SuJYY=";
 
   mypy-boto3-ecr =
-    buildMypyBoto3Package "ecr" "1.41.0"
-      "sha256-cVB8BDcAj7fGHNXPJV0x44UD4Selro2xUHC1tmg7JwQ=";
+    buildMypyBoto3Package "ecr" "1.41.2"
+      "sha256-yHCyY3+bpvH2lntEjxTyn876NY9FIbpEmsx5IbaCGSA=";
 
   mypy-boto3-ecr-public =
     buildMypyBoto3Package "ecr-public" "1.41.0"
