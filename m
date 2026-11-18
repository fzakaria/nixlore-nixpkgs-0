From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] python3Packages.mypy-boto3-s3: 1.44.0 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:11 +0000
Message-ID: <589811.patch.4819a791d61b@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/4819a791d61b94d5ee8fabbe516051600b0db752
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ec4e3c054f86..6e0ff60b2861 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1158,8 +1158,8 @@ in
       "sha256-vNMuNKs1E/QuWDMYOYpnlFwE60f+a82JTUc7pILiRO0=";
 
   mypy-boto3-s3 =
-    buildMypyBoto3Package "s3" "1.44.0"
-      "sha256-7Zjwxqvq27NqltomGcj2jyEvZnFlje/dPrgMAYxxedo=";
+    buildMypyBoto3Package "s3" "1.44.5"
+      "sha256-cDOqIcd5gng+zMmAGZL242IieHt/yyKNs1eQqru69A0=";
 
   mypy-boto3-s3control =
     buildMypyBoto3Package "s3control" "1.44.0"
