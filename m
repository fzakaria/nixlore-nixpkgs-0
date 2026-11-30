From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.mypy-boto3-emr: 1.44.0 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:31 +0000
Message-ID: <595438.patch.d08d4da38713@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/d08d4da3871300af78da31a1de21e0d960b8fa73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6a551a44dc26..73cfb547bf16 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -495,8 +495,8 @@ in
       "sha256-NmQrphPzX2O3gcqVOzJLXK4pjvDP+8U1zzehG/P0b7k=";
 
   mypy-boto3-emr =
-    buildMypyBoto3Package "emr" "1.44.0"
-      "sha256-ac1scacBklkpXE7Cs8dckA6cY1G8WFg2ZfvCdfjjh2M=";
+    buildMypyBoto3Package "emr" "1.44.14"
+      "sha256-NQ2yjKCKHjnRZAkMg57+s4TKkHl34Wq2hoZ4smERqNs=";
 
   mypy-boto3-emr-containers =
     buildMypyBoto3Package "emr-containers" "1.44.2"
