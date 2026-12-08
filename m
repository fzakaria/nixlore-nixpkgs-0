From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.mypy-boto3-redshift-data: 1.44.0 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:34 +0000
Message-ID: <599102.patch.7f571d70ba1d@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/7f571d70ba1d186ddb766831124dedafb8be6d3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b0ce2cbf868b..9449cd1c0fee 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1094,8 +1094,8 @@ in
       "sha256-stjZd98wlINGz2fjIIFwruShPAV05b9q3V+rLcTC/Cs=";
 
   mypy-boto3-redshift-data =
-    buildMypyBoto3Package "redshift-data" "1.44.0"
-      "sha256-Xv2IMNTewEKU+ORort8seIq9iaN1rGvoaRhWPEo34u0=";
+    buildMypyBoto3Package "redshift-data" "1.44.20"
+      "sha256-9sx37k6+EzqtqoAlyCuKKu2pjUVItifhuK9+n8bpeMA=";
 
   mypy-boto3-redshift-serverless =
     buildMypyBoto3Package "redshift-serverless" "1.44.17"
