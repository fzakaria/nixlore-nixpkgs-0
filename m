From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python3Packages.mypy-boto3-s3: 1.44.6 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:37 +0000
Message-ID: <595438.patch.4b66f101d7df@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/4b66f101d7df470d291c02d76009235d53f21481
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f8cacf856eca..fb04401abd0d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1158,8 +1158,8 @@ in
       "sha256-vNMuNKs1E/QuWDMYOYpnlFwE60f+a82JTUc7pILiRO0=";
 
   mypy-boto3-s3 =
-    buildMypyBoto3Package "s3" "1.44.6"
-      "sha256-ghSeYaELp+HKs6LSxjMzcNgRQ7uT7iriNIw1Xn3yt+8=";
+    buildMypyBoto3Package "s3" "1.44.14"
+      "sha256-Wrc41agax3wmKC/f/5Hj3U735N0o3HQVOGQ5RvJIaz0=";
 
   mypy-boto3-s3control =
     buildMypyBoto3Package "s3control" "1.44.5"
