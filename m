From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/44] python3Packages.mypy-boto3-redshift: 1.43.50 -> 1.43.53
Date: Fri, 17 Jul 2026 07:50:58 +0000
Message-ID: <542846.patch.18b517b58499@nixpkgs.nixlore.dev>
In-Reply-To: <542846@nixpkgs.nixlore.dev>
References: <542846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542846/commits/18b517b58499d672b4c03c6629c677753abf0ab1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 205725e46979..6124ab97190c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1090,8 +1090,8 @@ in
       "sha256-11kfuBIlPjrL6NdBeo+23xYQfL9eeu+C7Gfi2aorNDI=";
 
   mypy-boto3-redshift =
-    buildMypyBoto3Package "redshift" "1.43.50"
-      "sha256-S122NUgI3c1ne3XjPlP3SUWVSPJoV4sHhE4V4HS145o=";
+    buildMypyBoto3Package "redshift" "1.43.53"
+      "sha256-2/74JuGL951aTIggrp5nLVT8nP3aigA0kI06e1wfows=";
 
   mypy-boto3-redshift-data =
     buildMypyBoto3Package "redshift-data" "1.43.0"
