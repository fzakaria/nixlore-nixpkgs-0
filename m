From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.mypy-boto3-efs: 1.44.14 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:46 +0000
Message-ID: <597879.patch.c8fb81b08f1a@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/c8fb81b08f1ad480ef81d0f9cfbbb86387f9a318
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d45fe490d42d..7279b9c0aebf 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -463,8 +463,8 @@ in
       "sha256-4Woiku3kxnC6lS1WiPa1GEGj833ltO+S44kXG1/vbfk=";
 
   mypy-boto3-efs =
-    buildMypyBoto3Package "efs" "1.44.14"
-      "sha256-injCHoUrsWs6ugMngUVqzqPCxJcSa0iFPLITI5YEbI4=";
+    buildMypyBoto3Package "efs" "1.44.19"
+      "sha256-j0g+9OE1tK38IyptINdZ2V/UK8uOnfpBmq/j0pGhhSo=";
 
   mypy-boto3-eks =
     buildMypyBoto3Package "eks" "1.44.17"
