From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.mypy-boto3-kendra: 1.43.23 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:27 +0000
Message-ID: <586486.patch.5f27d89887e4@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/5f27d89887e45d385737f237644ab9bf40746821
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bdb61a327b01..3f3b0e4a6996 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -714,8 +714,8 @@ in
       "sha256-q+Tnmh/V17hFstRU4hdifr+C7uklapCndCqkJhFiBOQ=";
 
   mypy-boto3-kendra =
-    buildMypyBoto3Package "kendra" "1.43.23"
-      "sha256-zrQQQNejq/o1IQTpwQO2roa5RYTegdkRxPsmEEZKCFc=";
+    buildMypyBoto3Package "kendra" "1.44.0"
+      "sha256-N8hZHgnn/dzQECcZpMiX/LvSKHo5XA6k8Yh/dwDiAtY=";
 
   mypy-boto3-kendra-ranking =
     buildMypyBoto3Package "kendra-ranking" "1.43.55"
