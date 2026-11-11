From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.mypy-boto3-dlm: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:21 +0000
Message-ID: <586486.patch.2e0e8cd35f3c@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/2e0e8cd35f3ccff6a5533c579b0d22dbcb6c373c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b9b81baf849c..8e9bf9af5efd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -407,8 +407,8 @@ in
       "sha256-u6i3fJH4Yrq184pZaSu0yTmMoX/M1klPvAcU0JKalFQ=";
 
   mypy-boto3-dlm =
-    buildMypyBoto3Package "dlm" "1.43.0"
-      "sha256-jkgV+/T/mGbAFQh46ZYBLTM66Rtd762XUUsbcFciJkk=";
+    buildMypyBoto3Package "dlm" "1.44.0"
+      "sha256-2P9ZsVJFrQpzvA1sgXrN9BGsxlZhJX/ipvRqfg2zdXI=";
 
   mypy-boto3-dms =
     buildMypyBoto3Package "dms" "1.43.59"
