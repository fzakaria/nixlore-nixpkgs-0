From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.mypy-boto3-dynamodb: 1.43.106 -> 1.43.115
Date: Tue, 20 Oct 2026 17:27:30 +0000
Message-ID: <576482.patch.74c8270199ec@nixpkgs.nixlore.dev>
In-Reply-To: <576482@nixpkgs.nixlore.dev>
References: <576482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576482/commits/74c8270199ecf1873bb284addfc6fa72cf74bfca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 39ed01045afa..b481b90b324e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -431,8 +431,8 @@ in
       "sha256-LE8moRJrwRp3T4UGkj+vdRyq9Qw7t/UxcQm1Dw3/Dfs=";
 
   mypy-boto3-dynamodb =
-    buildMypyBoto3Package "dynamodb" "1.43.106"
-      "sha256-tRRy8nq1XIPZgyac/y5hje6SOFHEM7fJM9IaD4sOGL4=";
+    buildMypyBoto3Package "dynamodb" "1.43.115"
+      "sha256-98yiJ+1kKHD1wxy1U1ze+czLjlhX8WIvoqjDVx5qTBk=";
 
   mypy-boto3-dynamodbstreams =
     buildMypyBoto3Package "dynamodbstreams" "1.43.114"
