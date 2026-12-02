From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.mypy-boto3-wafv2: 1.44.12 -> 1.44.16
Date: Wed, 02 Dec 2026 07:59:05 +0000
Message-ID: <596471.patch.1741bafa3681@nixpkgs.nixlore.dev>
In-Reply-To: <596471@nixpkgs.nixlore.dev>
References: <596471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596471/commits/1741bafa368188a9e5a9c1476cf83cbf674447dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9324e6e70699..6db0647f10dd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1394,8 +1394,8 @@ in
       "sha256-w9vJJlz7d/O/igNLx9lAb0uQBMxJaJt2Qq336nvfrBk=";
 
   mypy-boto3-wafv2 =
-    buildMypyBoto3Package "wafv2" "1.44.12"
-      "sha256-0tJldEZqeZdem9jVT6YX5+tKTp7nofx+RvRgqtgEoSY=";
+    buildMypyBoto3Package "wafv2" "1.44.16"
+      "sha256-0f2S1jWUMJbkdDsw3DfMqsgwP3+jq9LCv5TT5ZBybAo=";
 
   mypy-boto3-wellarchitected =
     buildMypyBoto3Package "wellarchitected" "1.44.4"
