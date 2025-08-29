From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] python312Packages.mypy-boto3-waf: 1.40.0 -> 1.40.20
Date: Fri, 29 Aug 2025 10:15:35 +0000
Message-ID: <438208.patch.be372a21c1f1@nixpkgs.nixlore.dev>
In-Reply-To: <438208@nixpkgs.nixlore.dev>
References: <438208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438208/commits/be372a21c1f122e733d8d3f16c671c8247ae48e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a1fa82e1f56b..ebcd68dbbf2e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1389,8 +1389,8 @@ rec {
       "sha256-I2rPZoC+WSv7qNHD/UKqeACtX11wyse4CKBFy7hoBfI=";
 
   mypy-boto3-waf =
-    buildMypyBoto3Package "waf" "1.40.0"
-      "sha256-OTU77sd04w1esOd5pEN6X2faLVkJK/08J9SpURLEe1Y=";
+    buildMypyBoto3Package "waf" "1.40.20"
+      "sha256-ypvb9EgrioTSxnTcoiEO7XV5xACxGhY9HUPbOeWVFBI=";
 
   mypy-boto3-waf-regional =
     buildMypyBoto3Package "waf-regional" "1.40.18"
