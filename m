From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] python3Packages.mypy-boto3-opensearch: 1.43.105 -> 1.43.110
Date: Sat, 10 Oct 2026 07:44:51 +0000
Message-ID: <572376.patch.8e95cf0f18ea@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/8e95cf0f18ea55c4c30c542b4b60aa73489e1964
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 46386b20c85f..39e4c6790649 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -966,8 +966,8 @@ in
       "sha256-+gOTCID2Ls2G3YIcw7Us8n3yieOaUDJ2U7W/fzKSDic=";
 
   mypy-boto3-opensearch =
-    buildMypyBoto3Package "opensearch" "1.43.105"
-      "sha256-ShV+UGwrnWTYe8FclbqD61GKBn+d/VxqNrRq2ip7OcQ=";
+    buildMypyBoto3Package "opensearch" "1.43.110"
+      "sha256-uVK/KdGP6aN9DOgZxIFLlv5gvWpFwoGW8OhqZE7WyRI=";
 
   mypy-boto3-opensearchserverless =
     buildMypyBoto3Package "opensearchserverless" "1.43.17"
