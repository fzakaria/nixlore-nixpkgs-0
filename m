From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] python3Packages.mypy-boto3-groundstation: 1.44.0 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:47 +0000
Message-ID: <597879.patch.634ecd26b45a@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/634ecd26b45a568b5d59e9e6d7d552c7ed75d34b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7279b9c0aebf..2fbd1778c170 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -586,8 +586,8 @@ in
       "sha256-l0ldyKL0+O+TJt+Zy6ya+YWkvqrEknp7+tXgCP8nqt8=";
 
   mypy-boto3-groundstation =
-    buildMypyBoto3Package "groundstation" "1.44.0"
-      "sha256-jrDKEzVbWw7yMV42xcFga9AiFvpFnGWSMWptsLUZUG8=";
+    buildMypyBoto3Package "groundstation" "1.44.19"
+      "sha256-eGqa9L/+Y6/UapDwRsktFTzvtZftyF5FKODViewcHYs=";
 
   mypy-boto3-guardduty =
     buildMypyBoto3Package "guardduty" "1.44.2"
