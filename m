From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.mypy-boto3-cognito-idp: 1.44.1 -> 1.44.3
Date: Sat, 14 Nov 2026 08:56:58 +0000
Message-ID: <588027.patch.670729310a28@nixpkgs.nixlore.dev>
In-Reply-To: <588027@nixpkgs.nixlore.dev>
References: <588027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588027/commits/670729310a284e2c2410c75d4767023a2db54b38
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 97d9ce77947c..3d8253c6375c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -311,8 +311,8 @@ in
       "sha256-tpBcm33XysDigsqEOphEtXQk7MEqBZnjWlZP8KiwBz8=";
 
   mypy-boto3-cognito-idp =
-    buildMypyBoto3Package "cognito-idp" "1.44.1"
-      "sha256-dV2td+BlQPETOr0G013JOlRdsmeeF950TNY58Da93Fw=";
+    buildMypyBoto3Package "cognito-idp" "1.44.3"
+      "sha256-zd4A/mCPC7dVLuD4NCQKRhie5gRFNUyCYgbnCEt9CAI=";
 
   mypy-boto3-cognito-sync =
     buildMypyBoto3Package "cognito-sync" "1.44.0"
