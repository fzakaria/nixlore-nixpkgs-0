From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python3Packages.mypy-boto3-dynamodb: 1.43.116 -> 1.43.124
Date: Thu, 05 Nov 2026 00:42:10 +0000
Message-ID: <583400.patch.5550c93a4819@nixpkgs.nixlore.dev>
In-Reply-To: <583400@nixpkgs.nixlore.dev>
References: <583400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583400/commits/5550c93a4819f217afdfb6db37ac4b16debae716
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 56269b3275a2..b7db841d2dc5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -431,8 +431,8 @@ in
       "sha256-LE8moRJrwRp3T4UGkj+vdRyq9Qw7t/UxcQm1Dw3/Dfs=";
 
   mypy-boto3-dynamodb =
-    buildMypyBoto3Package "dynamodb" "1.43.116"
-      "sha256-Q7FYzbVjAEuwtuY695BVd1W7U8lunqu/25fCsOW8rco=";
+    buildMypyBoto3Package "dynamodb" "1.43.124"
+      "sha256-QIytzi1TqS7LHkEZgcHhj5/2rAGHeGXDhZ5PRJVZEpM=";
 
   mypy-boto3-dynamodbstreams =
     buildMypyBoto3Package "dynamodbstreams" "1.43.114"
