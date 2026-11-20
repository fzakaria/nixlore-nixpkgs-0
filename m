From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] python3Packages.mypy-boto3-appstream: 1.44.5 -> 1.44.7
Date: Fri, 20 Nov 2026 14:04:00 +0000
Message-ID: <590871.patch.331680bf0f86@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/331680bf0f86c373ce295cdee84f3733bb69e1a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2dead256c260..15e81e236479 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -127,8 +127,8 @@ in
       "sha256-lqJ71yBDBos/5y0fUH5qClF6nbaAz1/Xw01VjBtXuss=";
 
   mypy-boto3-appstream =
-    buildMypyBoto3Package "appstream" "1.44.5"
-      "sha256-Q12mK1AsJnO9TKJAaPVGIeLO06yozmJ/0fn/J6nFzgc=";
+    buildMypyBoto3Package "appstream" "1.44.7"
+      "sha256-AiC7/d5474al9VHUA4xKzMNlc8ntEzTUV7AQQFcFGME=";
 
   mypy-boto3-appsync =
     buildMypyBoto3Package "appsync" "1.44.0"
