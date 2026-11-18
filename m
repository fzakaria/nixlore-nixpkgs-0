From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] python3Packages.mypy-boto3-s3control: 1.44.0 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:12 +0000
Message-ID: <589811.patch.62f0c84923c9@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/62f0c84923c9fc186de18353cee0ba3394fcda99
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6e0ff60b2861..e081842bcbfd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1162,8 +1162,8 @@ in
       "sha256-cDOqIcd5gng+zMmAGZL242IieHt/yyKNs1eQqru69A0=";
 
   mypy-boto3-s3control =
-    buildMypyBoto3Package "s3control" "1.44.0"
-      "sha256-QS+DHp0zS69sQ71IrXeUVtXLq6e/3WbuNW07F3wUBZY=";
+    buildMypyBoto3Package "s3control" "1.44.5"
+      "sha256-DCacG4XOoIsMxUqqLasT0pmss1KVSaSIKmzHAS2q1no=";
 
   mypy-boto3-s3outposts =
     buildMypyBoto3Package "s3outposts" "1.44.0"
