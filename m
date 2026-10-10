From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] python3Packages.mypy-boto3-meteringmarketplace: 1.43.80 -> 1.43.111
Date: Sat, 10 Oct 2026 07:44:58 +0000
Message-ID: <572376.patch.3e3bd2c3667d@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/3e3bd2c3667dfd4e88cd1a52d271b99f15461262
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 71abb909d911..e43b957c0830 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -898,8 +898,8 @@ in
       "sha256-13fAVct/Icy2iWt9z+fFyHLbp+7X6kZjLCtiiqC8Emc=";
 
   mypy-boto3-meteringmarketplace =
-    buildMypyBoto3Package "meteringmarketplace" "1.43.80"
-      "sha256-XFy1jhIJAzgEIrRNermVRAlw/ly5IPSNfm6Wa1wgyfs=";
+    buildMypyBoto3Package "meteringmarketplace" "1.43.111"
+      "sha256-9dj4q2GvgZJW0JIjve2rsuXKzV0kezc9wa/6QHrZTeY=";
 
   mypy-boto3-mgh =
     buildMypyBoto3Package "mgh" "1.43.0"
