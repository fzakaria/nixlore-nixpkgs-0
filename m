From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.mypy-boto3-redshift: 1.44.0 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:35 +0000
Message-ID: <595438.patch.649a9e6356b6@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/649a9e6356b68616dccf84c8da3044a306a9eabe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e6ca76be5f84..ac32c8ccf1e9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1090,8 +1090,8 @@ in
       "sha256-qUfsYDlgUfeIUEz0lhe2HLfbzRBT2aJY1wim+Y7qkp4=";
 
   mypy-boto3-redshift =
-    buildMypyBoto3Package "redshift" "1.44.0"
-      "sha256-6EOx0dk4YOiEqNzd2huvWGdL4JeFyiBetDnlvRzvxbw=";
+    buildMypyBoto3Package "redshift" "1.44.14"
+      "sha256-stjZd98wlINGz2fjIIFwruShPAV05b9q3V+rLcTC/Cs=";
 
   mypy-boto3-redshift-data =
     buildMypyBoto3Package "redshift-data" "1.44.0"
