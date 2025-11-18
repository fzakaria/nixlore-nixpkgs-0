From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] python312Packages.mypy-boto3-appstream: 1.40.70 -> 1.40.75
Date: Tue, 18 Nov 2025 11:54:26 +0000
Message-ID: <462869.patch.a409c32f39b4@nixpkgs.nixlore.dev>
In-Reply-To: <462869@nixpkgs.nixlore.dev>
References: <462869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462869/commits/a409c32f39b466807cf2230c9d15f8aa005e2395
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0cebd2d23de0..84561fa0a8a3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -130,8 +130,8 @@ in
       "sha256-t4mGNhPOii3GcMirgyvGZ53XmYf+GpWwMkL0RELswrs=";
 
   mypy-boto3-appstream =
-    buildMypyBoto3Package "appstream" "1.40.70"
-      "sha256-OYAAAjGnSDbydRZtW5rA01cDMBxSoSrXiuutZqwF3Nc=";
+    buildMypyBoto3Package "appstream" "1.40.75"
+      "sha256-7/Uhmaab+gyBfQBg+mG2kwMlDcxJgRBGNgtfAslYtuY=";
 
   mypy-boto3-appsync =
     buildMypyBoto3Package "appsync" "1.40.63"
