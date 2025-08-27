From: "Canaan Epperson" <c_eps@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.aws-cdk: 2.1004.0 -> 2.1027.0
Date: Wed, 27 Aug 2025 16:53:41 +0000
Message-ID: <437579.patch.712b3eb0114f@nixpkgs.nixlore.dev>
In-Reply-To: <437579@nixpkgs.nixlore.dev>
References: <437579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437579/commits/712b3eb0114f33af0e71f77bf26e6630894d0e34
X-GitHub-Login: Disciple153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aws/aws-cdk-cli/releases/tag/aws-cdk%40v2.1027.0
---
 pkgs/development/node-packages/node-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 8e8fa9375329..68e2fbf0d046 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -46036,10 +46036,10 @@ in
   aws-cdk = nodeEnv.buildNodePackage {
     name = "aws-cdk";
     packageName = "aws-cdk";
-    version = "2.1004.0";
+    version = "2.1027.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.1004.0.tgz";
-      sha512 = "3E5ICmSc7ZCZCwLX7NY+HFmmdUYgRaL+67h/BDoDQmkhx9StC8wG4xgzHFY9k8WQS0+ib/MP28f2d9yzHtQLlQ==";
+      url = "https://registry.npmjs.org/aws-cdk/-/aws-cdk-2.1027.0.tgz";
+      sha512 = "oo2d1o8L1GBmAG4cDzIloEBOkijf1VzpZKJJguAodUCffDDOaAd6zjEbQbedb3SY+Vg+8m9OUOEXzeLMMg3GPQ==";
     };
     buildInputs = globalBuildInputs;
     meta = {
