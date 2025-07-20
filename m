From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] python312Packages.mypy-boto3-outposts: 1.39.0 -> 1.39.9
Date: Sun, 20 Jul 2025 10:13:54 +0000
Message-ID: <426874.patch.6a843b28d8ce@nixpkgs.nixlore.dev>
In-Reply-To: <426874@nixpkgs.nixlore.dev>
References: <426874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426874/commits/6a843b28d8ce66c883d968221ef4fc0025a3034b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bbbe0a41925b..62a6f1a0d17d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -994,8 +994,8 @@ rec {
       "sha256-V9cGwQuN8vJTENA/8Tn0+C0s08VcwuH0ZngMUKh6voM=";
 
   mypy-boto3-outposts =
-    buildMypyBoto3Package "outposts" "1.39.0"
-      "sha256-A22ci63beDqQdi+POVH71LQ//qLZPMksMDKYkIi/cRg=";
+    buildMypyBoto3Package "outposts" "1.39.9"
+      "sha256-+itEE+n2N2N9BqHA7N8dWES7sJFIQRa5IqA8BEclkZI=";
 
   mypy-boto3-panorama =
     buildMypyBoto3Package "panorama" "1.39.0"
