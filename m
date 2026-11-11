From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.mypy-boto3-discovery: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:20 +0000
Message-ID: <586486.patch.1a581ec19199@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/1a581ec19199db8e26a7a14564d777a9182f087f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2be6158edbc6..b9b81baf849c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -403,8 +403,8 @@ in
       "sha256-h5k/Omrf7iAoXWP0Rs84nkIbb7Qhj3cgNjQC+3uwnCE=";
 
   mypy-boto3-discovery =
-    buildMypyBoto3Package "discovery" "1.43.0"
-      "sha256-+JRa3rx25BROhc3oXbMEW44C6aBj5hK1upz8kqU4MAY=";
+    buildMypyBoto3Package "discovery" "1.44.0"
+      "sha256-u6i3fJH4Yrq184pZaSu0yTmMoX/M1klPvAcU0JKalFQ=";
 
   mypy-boto3-dlm =
     buildMypyBoto3Package "dlm" "1.43.0"
