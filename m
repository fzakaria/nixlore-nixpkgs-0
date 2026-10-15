From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] python3Packages.mypy-boto3-lakeformation: 1.43.0 -> 1.43.113
Date: Thu, 15 Oct 2026 13:52:05 +0000
Message-ID: <574463.patch.df8f3c58198c@nixpkgs.nixlore.dev>
In-Reply-To: <574463@nixpkgs.nixlore.dev>
References: <574463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574463/commits/df8f3c58198c035878494ba298327caea99afcbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 30aff3f2739f..0a8753240069 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -762,8 +762,8 @@ in
       "sha256-pNI/AYQip5vEqIZnb2PrpUipiwb13NA5XkJNfEcus0A=";
 
   mypy-boto3-lakeformation =
-    buildMypyBoto3Package "lakeformation" "1.43.0"
-      "sha256-gYTCgaRwH3zKi6gg4MC8DUwXQT+jZO6lqc/vi+JUahU=";
+    buildMypyBoto3Package "lakeformation" "1.43.113"
+      "sha256-EpsTSth9/rJZHoco1YLkOzvOnT0UKg3bPm5688DyQbk=";
 
   mypy-boto3-lambda =
     buildMypyBoto3Package "lambda" "1.43.112"
