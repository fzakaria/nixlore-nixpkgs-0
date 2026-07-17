From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.classify-imports: 4.2.0 -> 4.5.0
Date: Fri, 17 Jul 2026 00:56:05 +0000
Message-ID: <542762.patch.a3d24c21e7a3@nixpkgs.nixlore.dev>
In-Reply-To: <542762@nixpkgs.nixlore.dev>
References: <542762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542762/commits/a3d24c21e7a39f28b442519a9b93d43637acf64b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/classify-imports/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/classify-imports/default.nix b/pkgs/development/python-modules/classify-imports/default.nix
index 35a5d8663db1..b526b1168d79 100644
--- a/pkgs/development/python-modules/classify-imports/default.nix
+++ b/pkgs/development/python-modules/classify-imports/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "classify-imports";
-  version = "4.2.0";
+  version = "4.5.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "asottile";
     repo = "classify-imports";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f5wZfisKz9WGdq6u0rd/zg2CfMwWvQeR8xZQNbD7KfU=";
+    hash = "sha256-ae2z1AARVMS0OgkmqPSm9BYu2WHNOB/iVhq9b4qEPPM=";
   };
 
   build-system = [ setuptools ];
