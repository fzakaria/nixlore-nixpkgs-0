From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python312Packages.mypy-boto3-opensearchserverless: 1.39.0 -> 1.39.16
Date: Thu, 31 Jul 2025 08:20:14 +0000
Message-ID: <429779.patch.b76d88a0bc01@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/b76d88a0bc019ee626c0e4f0eab7e021064ed676
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b773b2034875..027b4f537404 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -974,8 +974,8 @@ rec {
       "sha256-GVl2DEuM5xkd0Jm1zJW6tYr6990GnYjlZ5xi2roPUss=";
 
   mypy-boto3-opensearchserverless =
-    buildMypyBoto3Package "opensearchserverless" "1.39.0"
-      "sha256-fEGMp3ccv+I8pymNPXJM1iK+7HJZKbKLfEwxN8eaj6c=";
+    buildMypyBoto3Package "opensearchserverless" "1.39.16"
+      "sha256-XPh84t1HB54OjefWTz6fQ9yl66GM4qruD2jFKEAWJC4=";
 
   mypy-boto3-opsworks =
     buildMypyBoto3Package "opsworks" "1.39.0"
