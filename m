From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] python312Packages.mypy-boto3-s3: 1.39.2 -> 1.39.5
Date: Sun, 20 Jul 2025 10:13:58 +0000
Message-ID: <426874.patch.2f5eb7ad9695@nixpkgs.nixlore.dev>
In-Reply-To: <426874@nixpkgs.nixlore.dev>
References: <426874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426874/commits/2f5eb7ad96955039adfc582ba3d28683295ff8c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index cb62a659bee9..79ec9e467066 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1162,8 +1162,8 @@ rec {
       "sha256-MWw9jSrR4rJP3y+FXjt4vvckjh9lQ0IDZLA7wqA90q4=";
 
   mypy-boto3-s3 =
-    buildMypyBoto3Package "s3" "1.39.2"
-      "sha256-4Zd+6TrVei2VM6OX5iVaQcobIGAYdiwc9GFCceb+3ok=";
+    buildMypyBoto3Package "s3" "1.39.5"
+      "sha256-szmpEo6W6vdPh8QO5CcR24LTGkUIW6eLJirnaDy55fA=";
 
   mypy-boto3-s3control =
     buildMypyBoto3Package "s3control" "1.39.2"
