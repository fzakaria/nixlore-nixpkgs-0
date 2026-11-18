From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] python3Packages.mypy-boto3-apigateway: 1.44.0 -> 1.44.5
Date: Wed, 18 Nov 2026 08:19:55 +0000
Message-ID: <589811.patch.4f9b8bc3936f@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/4f9b8bc3936fa3b046df4886b8c45d349eddee33
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 93b045cd2efb..5c8a612ff914 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -75,8 +75,8 @@ in
       "sha256-zN8eKHLqOIWxBKti84XvvjXuf6rIAOV46zmswFN7Ehs=";
 
   mypy-boto3-apigateway =
-    buildMypyBoto3Package "apigateway" "1.44.0"
-      "sha256-v24/hRXoCubY2DskATFYhI+v7O4uYKSCtGB1jJxEDSc=";
+    buildMypyBoto3Package "apigateway" "1.44.5"
+      "sha256-NZgqzFZOk7cOR8yU1dxohinrIw9vs8Sn1VnxB2YmcW8=";
 
   mypy-boto3-apigatewaymanagementapi =
     buildMypyBoto3Package "apigatewaymanagementapi" "1.44.0"
