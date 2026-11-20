From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] python3Packages.mypy-boto3-route53resolver: 1.44.0 -> 1.44.7
Date: Fri, 20 Nov 2026 14:04:23 +0000
Message-ID: <590871.patch.a06cee73816f@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/a06cee73816f569870405322c5e996c76254f59f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dcb919467398..db60ce0b9f5a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1150,8 +1150,8 @@ in
       "sha256-tFeCRnPA04a/tvrOuS+lbFZOCbNlqN49Z+YpnhBtsCc=";
 
   mypy-boto3-route53resolver =
-    buildMypyBoto3Package "route53resolver" "1.44.0"
-      "sha256-FJhdetbWUDYFKIw6i3OvMGDc+iRS20SqxUDTB6zhX4E=";
+    buildMypyBoto3Package "route53resolver" "1.44.7"
+      "sha256-vWiX3Q6paxGj7yd+miYnampsOLvgOPZBPfJmvZnzCQQ=";
 
   mypy-boto3-rum =
     buildMypyBoto3Package "rum" "1.44.5"
