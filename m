From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.mypy-boto3-sagemaker: 1.44.20 -> 1.44.21
Date: Thu, 10 Dec 2026 07:41:32 +0000
Message-ID: <600207.patch.e3d8a8a6b7e3@nixpkgs.nixlore.dev>
In-Reply-To: <600207@nixpkgs.nixlore.dev>
References: <600207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600207/commits/e3d8a8a6b7e34edf1d8c40d54ce9f80d076b636d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 70ce7c1e7cb7..5a681004aa31 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1170,8 +1170,8 @@ in
       "sha256-K1NDjbl3sfaZA+x8upUQkEfojgK0Ig556B+Ixo7wYjQ=";
 
   mypy-boto3-sagemaker =
-    buildMypyBoto3Package "sagemaker" "1.44.20"
-      "sha256-rX+3gO5IpG/mu/MugbkALjdLLiL+7aoJhCT31mAkfuk=";
+    buildMypyBoto3Package "sagemaker" "1.44.21"
+      "sha256-UHZwqgsIDHLvRGmWdPoPUYjQzmhpRhDsQx2jayHp/CE=";
 
   mypy-boto3-sagemaker-a2i-runtime =
     buildMypyBoto3Package "sagemaker-a2i-runtime" "1.44.0"
