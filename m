From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python3Packages.mypy-boto3-imagebuilder: 1.43.94 -> 1.43.101
Date: Fri, 25 Sep 2026 06:55:25 +0000
Message-ID: <566734.patch.4f729f542483@nixpkgs.nixlore.dev>
In-Reply-To: <566734@nixpkgs.nixlore.dev>
References: <566734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566734/commits/4f729f5424832926a10df9c8d2b884c66f73fd24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 56bfeb34fc7d..b5786778cfb0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -610,8 +610,8 @@ in
       "sha256-9lzXp7Ug90MSZ7WdMiXoMnUiaAA9zCk/oS6gc0ulEMo=";
 
   mypy-boto3-imagebuilder =
-    buildMypyBoto3Package "imagebuilder" "1.43.94"
-      "sha256-2qbOe8e+74Ok8lBlkbAXFAuo8OKPeNDK+NltaoN/bxg=";
+    buildMypyBoto3Package "imagebuilder" "1.43.101"
+      "sha256-UkjmvgboVOge8SK0Px9axt06wetmVHBzZtEihEyXZo0=";
 
   mypy-boto3-importexport =
     buildMypyBoto3Package "importexport" "1.43.0"
