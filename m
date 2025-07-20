From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/25] python312Packages.mypy-boto3-mediaconvert: 1.39.0 -> 1.39.9
Date: Sun, 20 Jul 2025 10:13:51 +0000
Message-ID: <426874.patch.4f1fa8ab504f@nixpkgs.nixlore.dev>
In-Reply-To: <426874@nixpkgs.nixlore.dev>
References: <426874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426874/commits/4f1fa8ab504f0df5206045daecc541c09fa79497
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ad359492ac4b..dc8aa4ff851e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -862,8 +862,8 @@ rec {
       "sha256-lV6OYMq38rygAB43zS+JqEmB9Jf1im/kBGTC01NquT0=";
 
   mypy-boto3-mediaconvert =
-    buildMypyBoto3Package "mediaconvert" "1.39.0"
-      "sha256-uAn1bdgNVWL7cgdX6zRnLt1FncnrndcmyLGXOQchAUU=";
+    buildMypyBoto3Package "mediaconvert" "1.39.9"
+      "sha256-Lfr3j+tyf5BNz8MSc10Jtv5EeIdjVPep/GbWdqapMyw=";
 
   mypy-boto3-medialive =
     buildMypyBoto3Package "medialive" "1.39.0"
