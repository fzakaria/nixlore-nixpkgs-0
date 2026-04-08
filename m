From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] python3Packages.mypy-boto3-accessanalyzer: 1.42.3 -> 1.42.85
Date: Wed, 08 Apr 2026 10:16:02 +0000
Message-ID: <507847.patch.854eaa961a1f@nixpkgs.nixlore.dev>
In-Reply-To: <507847@nixpkgs.nixlore.dev>
References: <507847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507847/commits/854eaa961a1f48c2d8e9a0cb898e28e8710b7ee8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 57862d1b0637..fa587c946a90 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -43,8 +43,8 @@ let
 in
 {
   mypy-boto3-accessanalyzer =
-    buildMypyBoto3Package "accessanalyzer" "1.42.3"
-      "sha256-6eYpAzfuDqzsW0FYFpdZ4TpdPeS0D+s8Y7LX8B1QwOw=";
+    buildMypyBoto3Package "accessanalyzer" "1.42.85"
+      "sha256-L62TL/CQ3heDwvDw/MX7M3A0UukHWp1bf1ez10i5Bwc=";
 
   mypy-boto3-account =
     buildMypyBoto3Package "account" "1.42.6"
