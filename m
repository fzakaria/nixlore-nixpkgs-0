From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] python3Packages.mypy-boto3-codepipeline: 1.44.0 -> 1.44.1
Date: Thu, 12 Nov 2026 07:12:16 +0000
Message-ID: <587053.patch.45c44994e016@nixpkgs.nixlore.dev>
In-Reply-To: <587053@nixpkgs.nixlore.dev>
References: <587053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587053/commits/45c44994e01642a91a3ce95c7496113078dbd41c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ac436613a3c9..6138941dd1ad 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -291,8 +291,8 @@ in
       "sha256-Du84JaqpcEGPFMRrXZnsrtn4GJKyu4Ct4s4jiLYyXTI=";
 
   mypy-boto3-codepipeline =
-    buildMypyBoto3Package "codepipeline" "1.44.0"
-      "sha256-rf4lTPUsFw2s3AnTte1vdEma/nHQPNU0PL0aRO/u8Gw=";
+    buildMypyBoto3Package "codepipeline" "1.44.1"
+      "sha256-1sxhDhpwG0cuJoVueYj/r0ZIM6FjUg09mmQEhgKVyMQ=";
 
   mypy-boto3-codestar =
     buildMypyBoto3Package "codestar" "1.35.0"
