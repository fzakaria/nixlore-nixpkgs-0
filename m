From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python312Packages.mypy-boto3-glue: 1.39.12 -> 1.40.0
Date: Fri, 01 Aug 2025 19:21:18 +0000
Message-ID: <430197.patch.4ed6bb347078@nixpkgs.nixlore.dev>
In-Reply-To: <430197@nixpkgs.nixlore.dev>
References: <430197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430197/commits/4ed6bb347078ff34d1e4efc765fd0069810881ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 83abc84864a3..e6968d57b171 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -574,8 +574,8 @@ rec {
       "sha256-So/NDL0KF5iypLYitnJ/38C5RovqBGXcUhHtlEMnjMM=";
 
   mypy-boto3-glue =
-    buildMypyBoto3Package "glue" "1.39.12"
-      "sha256-7k4hI6y282CI5Tm1i+smjIHO6N83mFlE2cY3SngekXo=";
+    buildMypyBoto3Package "glue" "1.40.0"
+      "sha256-mrP7ztL3Pl4/pJlAtn+eq2TEFX9kWRBT7GsK0oJKDuk=";
 
   mypy-boto3-grafana =
     buildMypyBoto3Package "grafana" "1.39.0"
