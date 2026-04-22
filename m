From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.mypy-boto3-snowball: 1.42.3 -> 1.42.93
Date: Wed, 22 Apr 2026 11:04:58 +0000
Message-ID: <512339.patch.3ed5bd7db8e2@nixpkgs.nixlore.dev>
In-Reply-To: <512339@nixpkgs.nixlore.dev>
References: <512339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512339/commits/3ed5bd7db8e2e20186f18f98df149718680848b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3b79af4fbd79..347f15b9920b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1278,8 +1278,8 @@ in
       "sha256-wNuzufARcqJ8liqDq2uSLxf6OvHt6ILm4uwi2mZ22rM=";
 
   mypy-boto3-snowball =
-    buildMypyBoto3Package "snowball" "1.42.3"
-      "sha256-hRI6ESK7/wbcKYo5aB2W5QXQ0hDrfKIHTTyN/RpEYrA=";
+    buildMypyBoto3Package "snowball" "1.42.93"
+      "sha256-SUWzgGwyfU5afIs2m2LHdiRX0D1vYGdQUrOEHe498Z8=";
 
   mypy-boto3-sns =
     buildMypyBoto3Package "sns" "1.42.3"
