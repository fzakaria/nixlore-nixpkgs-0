From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python312Packages.mypy-boto3-grafana: 1.41.0 -> 1.42.3
Date: Fri, 05 Dec 2025 14:37:54 +0000
Message-ID: <468128.patch.d735031fb2fd@nixpkgs.nixlore.dev>
In-Reply-To: <468128@nixpkgs.nixlore.dev>
References: <468128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468128/commits/d735031fb2fd4c81c6504c1be9899e31d2b18ab8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ecd3bb6d6575..3da508b8f0ea 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -577,8 +577,8 @@ in
     buildMypyBoto3Package "glue" "1.42.3"
       "sha256-HjRzAQUvBJ0p1oU6rHwM50gvFFeEWN4P85M5KxR4Wh0=";
   mypy-boto3-grafana =
-    buildMypyBoto3Package "grafana" "1.41.0"
-      "sha256-VxPgHHmT0p2YQuCnVfi7pNIFuUEaNCBJkghTXqP6e1E=";
+    buildMypyBoto3Package "grafana" "1.42.3"
+      "sha256-wVeFhJIXV8wFQpCizH8IUh6JAFg+S67aTR60dqWk/3M=";
 
   mypy-boto3-greengrass =
     buildMypyBoto3Package "greengrass" "1.41.0"
