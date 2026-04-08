From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] python3Packages.mypy-boto3-dlm: 1.42.3 -> 1.42.84
Date: Wed, 08 Apr 2026 10:16:06 +0000
Message-ID: <507847.patch.07c924980bb3@nixpkgs.nixlore.dev>
In-Reply-To: <507847@nixpkgs.nixlore.dev>
References: <507847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507847/commits/07c924980bb3fae0ff4538f1009509f5f4b996b8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c86b1b3362b2..db5c71393d62 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -407,8 +407,8 @@ in
       "sha256-rZxsnERZZWod9U+7IyPVFYSncmbpNwtzoGQopSkb9sk=";
 
   mypy-boto3-dlm =
-    buildMypyBoto3Package "dlm" "1.42.3"
-      "sha256-oqmjFYk0Wfo+PF2ho1+noYSXlpivcwLCoLL66d052Q0=";
+    buildMypyBoto3Package "dlm" "1.42.84"
+      "sha256-2oHpWP361CWG0XoAaiy5hxKAK9PBBdbyRNiDjLJ6/6U=";
 
   mypy-boto3-dms =
     buildMypyBoto3Package "dms" "1.42.80"
