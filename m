From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] python3Packages.mypy-boto3-lambda: 1.44.4 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:07 +0000
Message-ID: <589811.patch.e40351ad34f3@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/e40351ad34f3ceabb6dd1cd8a2dac946bc3f3463
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 38884ebc5537..d1e314e16751 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -766,8 +766,8 @@ in
       "sha256-kE1xY1aY4Z1DKIV6qflz1Jl+P0oDSQTJReIKzq/+fus=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.44.4"
-      "sha256-t2lnthZ7W+ZUN5hQB0KU1cqVu5nTgJQGVBU9kdCMqDI=";
+    buildMypyBoto3Package "lambda" "1.44.5"
+      "sha256-phh+41YSxcJxz/2MeGg/A1IV/vw6bbvpIm0uAMzHvxU=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.44.0"
