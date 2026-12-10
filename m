From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.mypy-boto3-lambda: 1.44.7 -> 1.44.21
Date: Thu, 10 Dec 2026 07:41:30 +0000
Message-ID: <600207.patch.a0f904cdf31b@nixpkgs.nixlore.dev>
In-Reply-To: <600207@nixpkgs.nixlore.dev>
References: <600207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600207/commits/a0f904cdf31b077fb05aef2d89bedc32d9074f88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 72315f48f963..f1f0f79bedd9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -766,8 +766,8 @@ in
       "sha256-t/vtn0eeQUYkb4mbZdPFsa7E5ke67gv46dxsvZahqVc=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.44.7"
-      "sha256-7Ycaz/di79e/hTp4BFDx56DyEi7dtbrO6qKya39v4a0=";
+    buildMypyBoto3Package "lambda" "1.44.21"
+      "sha256-kzxHT9ChVArNqwRs+M2FBkCGRL05heY29nCVhaTE9pg=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.44.0"
