From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.mypy-boto3-customer-profiles: 1.43.123 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:10 +0000
Message-ID: <586486.patch.9d93f017fdc1@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/9d93f017fdc1cd670d5f3c4aa50f152f476b732d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5c2fcb0b073f..4675c08e1190 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -363,8 +363,8 @@ in
       "sha256-bSi5O0X+E8QhoKlKkT4CMOlmcc/SGlzxFxSwgmf4Raw=";
 
   mypy-boto3-customer-profiles =
-    buildMypyBoto3Package "customer-profiles" "1.43.123"
-      "sha256-9pbc5q9CLJRB0kotKRkKRKiMCJcaYkiwzurxzPVoLf8=";
+    buildMypyBoto3Package "customer-profiles" "1.44.0"
+      "sha256-wMwOGcnBbmwl6EGCzby/VjNvhEfvhymWRBPZupoIyoE=";
 
   mypy-boto3-databrew =
     buildMypyBoto3Package "databrew" "1.43.115"
