From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python3Packages.mypy-boto3-gamelift: 1.43.66 -> 1.43.110
Date: Sat, 10 Oct 2026 07:44:44 +0000
Message-ID: <572376.patch.892b4ef1403c@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/892b4ef1403c11ec71591bef7e42c159117b7011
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
