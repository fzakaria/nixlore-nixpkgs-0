From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.mypy-boto3-ssm: 1.43.104 -> 1.43.126
Date: Mon, 09 Nov 2026 07:41:41 +0000
Message-ID: <585300.patch.a011f1ec6fcc@nixpkgs.nixlore.dev>
In-Reply-To: <585300@nixpkgs.nixlore.dev>
References: <585300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585300/commits/a011f1ec6fcc086d6200429e2fe8b6e903f7543b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 75a6e63d721c..a356070200af 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1290,8 +1290,8 @@ in
       "sha256-Psjh5lHoMK/89/4VGy4wkLjqmNc8sGkFOwnKTH9MhjY=";
 
   mypy-boto3-ssm =
-    buildMypyBoto3Package "ssm" "1.43.104"
-      "sha256-Gx4Ydi5rnOr3NegWWm29eJsQ2U9W9wTvAQ0Mi77wWcw=";
+    buildMypyBoto3Package "ssm" "1.43.126"
+      "sha256-V7lfx4OTvMTuJmKBAenkkuCqXxdP4aRWM3K6jEa2mEw=";
 
   mypy-boto3-ssm-contacts =
     buildMypyBoto3Package "ssm-contacts" "1.43.0"
