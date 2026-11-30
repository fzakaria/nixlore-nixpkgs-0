From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.mypy-boto3-redshift-serverless: 1.44.0 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:36 +0000
Message-ID: <595438.patch.2a08ec8d31f6@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/2a08ec8d31f6fc83116e23956e1604f459fe22ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ac32c8ccf1e9..f8cacf856eca 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1098,8 +1098,8 @@ in
       "sha256-Xv2IMNTewEKU+ORort8seIq9iaN1rGvoaRhWPEo34u0=";
 
   mypy-boto3-redshift-serverless =
-    buildMypyBoto3Package "redshift-serverless" "1.44.0"
-      "sha256-uaz71iq4j12wSYv3SFXvwfduypcndqeFJmDGhdp3hc4=";
+    buildMypyBoto3Package "redshift-serverless" "1.44.14"
+      "sha256-mrZE4dFqy16scGZ52m4OTJkSMTgmzVDdMeXA0FLNauU=";
 
   mypy-boto3-rekognition =
     buildMypyBoto3Package "rekognition" "1.44.0"
