From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python312Packages.mypy-boto3-lambda: 1.39.0 -> 1.39.11
Date: Tue, 22 Jul 2025 20:32:59 +0000
Message-ID: <427560.patch.eca08dd18015@nixpkgs.nixlore.dev>
In-Reply-To: <427560@nixpkgs.nixlore.dev>
References: <427560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427560/commits/eca08dd180155af9a3d653dc222d7b86e39aba30
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 737f4311c52a..98c6d1332a15 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -770,8 +770,8 @@ rec {
       "sha256-UMrR80IPpkYrz4iBsArrjWbt+n58KmNOIFUUlp05eNk=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.39.0"
-      "sha256-ZDoMZQQn6ElClTDZtXDm1XPecnSYQZPxggM8y/ylXQw=";
+    buildMypyBoto3Package "lambda" "1.39.11"
+      "sha256-qYZ7pUztjP0el3r67gU9EmTI1k7yFf6NEyuaOkc2/gc=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.39.0"
