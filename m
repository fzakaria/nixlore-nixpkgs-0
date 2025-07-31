From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python312Packages.mypy-boto3-location: 1.39.0 -> 1.39.16
Date: Thu, 31 Jul 2025 08:20:13 +0000
Message-ID: <429779.patch.04715fbdefa4@nixpkgs.nixlore.dev>
In-Reply-To: <429779@nixpkgs.nixlore.dev>
References: <429779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429779/commits/04715fbdefa45b071bd8977897355193f3940d59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1b5f472fb726..b773b2034875 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -806,8 +806,8 @@ rec {
       "sha256-nKniYx8pYpGOA4Zz560MDdcLWkV2lULW99ur+gSg0YY=";
 
   mypy-boto3-location =
-    buildMypyBoto3Package "location" "1.39.0"
-      "sha256-2/+yZjd+2VBsPDdaHx0yO8Cjhacv/7HxO9XgG+Vut+Q=";
+    buildMypyBoto3Package "location" "1.39.16"
+      "sha256-NVIOUNvDYSsksS2QyRwjxKGvupbju4G4ArqGaZOfPEQ=";
 
   mypy-boto3-logs =
     buildMypyBoto3Package "logs" "1.39.9"
