From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] python3Packages.mypy-boto3-cognito-idp: 1.43.51 -> 1.43.56
Date: Fri, 17 Jul 2026 07:50:40 +0000
Message-ID: <542846.patch.3678556213fd@nixpkgs.nixlore.dev>
In-Reply-To: <542846@nixpkgs.nixlore.dev>
References: <542846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542846/commits/3678556213fd0f45e8434370ae6da4c0590660ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7d906485bc56..f545cf7e72c1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -311,8 +311,8 @@ in
       "sha256-CavBKgp+dEMR2poR+bG2PgZb+wX1zlNmuOyJsV3LfVM=";
 
   mypy-boto3-cognito-idp =
-    buildMypyBoto3Package "cognito-idp" "1.43.51"
-      "sha256-MyoiGTw1IkqNIsiVkOpn1jcOWELNi6U39MMwW74pxXQ=";
+    buildMypyBoto3Package "cognito-idp" "1.43.56"
+      "sha256-1unLK6KE+o07UdozS1auXFWfm1wlwPIAxkRzRkCIyaY=";
 
   mypy-boto3-cognito-sync =
     buildMypyBoto3Package "cognito-sync" "1.43.0"
