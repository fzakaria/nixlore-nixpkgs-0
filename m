From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.mypy-boto3-apigateway: 1.43.0 -> 1.43.100
Date: Wed, 23 Sep 2026 11:25:17 +0000
Message-ID: <566154.patch.44d9baf1eceb@nixpkgs.nixlore.dev>
In-Reply-To: <566154@nixpkgs.nixlore.dev>
References: <566154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566154/commits/44d9baf1eceb1c5b0e097aa321cd6cb7365fbcde
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 32f55e84274d..0ccf4c9e50f6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -75,8 +75,8 @@ in
       "sha256-XrlXdqhPSVWqssEe+UuREy69icRZE/wCxvM5KVnHS64=";
 
   mypy-boto3-apigateway =
-    buildMypyBoto3Package "apigateway" "1.43.0"
-      "sha256-LoKLFyWsPkSm4DODnXkpqzblQse4osUJLAetitR+/VQ=";
+    buildMypyBoto3Package "apigateway" "1.43.100"
+      "sha256-rF9SUikJekEQgd/UV3AniO/mu6+zq6lTUw17bhgJwug=";
 
   mypy-boto3-apigatewaymanagementapi =
     buildMypyBoto3Package "apigatewaymanagementapi" "1.43.0"
