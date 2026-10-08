From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] python3Packages.mypy-boto3-gamelift: 1.43.66 -> 1.43.110
Date: Thu, 08 Oct 2026 05:40:49 +0000
Message-ID: <571617.patch.c738142b5334@nixpkgs.nixlore.dev>
In-Reply-To: <571617@nixpkgs.nixlore.dev>
References: <571617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571617/commits/c738142b5334164d3a2a2ccb7f4043ecdd5304c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9964d07cb282..16d17baf473b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -559,8 +559,8 @@ in
       "sha256-FSdU6KXKHsoHGiMWHkf5PhuYMOyzZ2ldWfQkFr1rOr4=";
 
   mypy-boto3-gamelift =
-    buildMypyBoto3Package "gamelift" "1.43.66"
-      "sha256-ApoGnTCfa7+GhGRUWWUStE5ad/gZQpCvGUd8ugcZh1g=";
+    buildMypyBoto3Package "gamelift" "1.43.110"
+      "sha256-ZtxDZbfEQx0mte1pExw5L+0vmFDu2VekKHSF0Wg1Dz4=";
 
   mypy-boto3-glacier =
     buildMypyBoto3Package "glacier" "1.43.0"
