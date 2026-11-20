From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] python3Packages.mypy-boto3-s3: 1.44.5 -> 1.44.6
Date: Fri, 20 Nov 2026 14:04:24 +0000
Message-ID: <590871.patch.accd3728c26b@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/accd3728c26bfe619d59a157ab40acc1c56ff452
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index db60ce0b9f5a..97359a9f7872 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1158,8 +1158,8 @@ in
       "sha256-vNMuNKs1E/QuWDMYOYpnlFwE60f+a82JTUc7pILiRO0=";
 
   mypy-boto3-s3 =
-    buildMypyBoto3Package "s3" "1.44.5"
-      "sha256-cDOqIcd5gng+zMmAGZL242IieHt/yyKNs1eQqru69A0=";
+    buildMypyBoto3Package "s3" "1.44.6"
+      "sha256-ghSeYaELp+HKs6LSxjMzcNgRQ7uT7iriNIw1Xn3yt+8=";
 
   mypy-boto3-s3control =
     buildMypyBoto3Package "s3control" "1.44.5"
