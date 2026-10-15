From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] python3Packages.mypy-boto3-meteringmarketplace: 1.43.111 -> 1.43.114
Date: Thu, 15 Oct 2026 13:52:18 +0000
Message-ID: <574463.patch.0c7808b90cd7@nixpkgs.nixlore.dev>
In-Reply-To: <574463@nixpkgs.nixlore.dev>
References: <574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574463/commits/0c7808b90cd7c16e55b80a8ddd23ef98c573e945
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f3e65d59e4d7..f85e030372f8 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -898,8 +898,8 @@ in
       "sha256-13fAVct/Icy2iWt9z+fFyHLbp+7X6kZjLCtiiqC8Emc=";
 
   mypy-boto3-meteringmarketplace =
-    buildMypyBoto3Package "meteringmarketplace" "1.43.111"
-      "sha256-9dj4q2GvgZJW0JIjve2rsuXKzV0kezc9wa/6QHrZTeY=";
+    buildMypyBoto3Package "meteringmarketplace" "1.43.114"
+      "sha256-MRxoDGfMSRz+NyIk4GYfHefo1vR9Jd54hFuTXykDun8=";
 
   mypy-boto3-mgh =
     buildMypyBoto3Package "mgh" "1.43.0"
