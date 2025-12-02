From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.mypy-boto3-compute-optimizer: 1.41.0 -> 1.41.5
Date: Tue, 02 Dec 2025 15:32:09 +0000
Message-ID: <467168.patch.73591c6f25bf@nixpkgs.nixlore.dev>
In-Reply-To: <467168@nixpkgs.nixlore.dev>
References: <467168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467168/commits/73591c6f25bf874687e705c56b0acda7c389b410
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4156670db52b..cb58d7a55244 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -330,8 +330,8 @@ in
       "sha256-9Y9OF18s2axyp0PTKD7azjTTq0PK34OkYeXPlWSYdxg=";
 
   mypy-boto3-compute-optimizer =
-    buildMypyBoto3Package "compute-optimizer" "1.41.0"
-      "sha256-S50+Wjro9Wzcq4PvaUbVfwxj0CLLqJ/Z+4D/qr6ojq4=";
+    buildMypyBoto3Package "compute-optimizer" "1.41.5"
+      "sha256-rspxHjYg99vV9GACUhQFZybbTzuLYza/EziWElWJn9c=";
 
   mypy-boto3-config =
     buildMypyBoto3Package "config" "1.41.0"
