From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.mypy-boto3-efs: 1.44.0 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:30 +0000
Message-ID: <595438.patch.1b35d434553e@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/1b35d434553e097dc6344b4df95bfec39e0f2969
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d4a8e2552ae6..6a551a44dc26 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -463,8 +463,8 @@ in
       "sha256-4Woiku3kxnC6lS1WiPa1GEGj833ltO+S44kXG1/vbfk=";
 
   mypy-boto3-efs =
-    buildMypyBoto3Package "efs" "1.44.0"
-      "sha256-zum8BQIQMFbSxnIjZr6OBJy8piuQg/55Tha1ICxprr4=";
+    buildMypyBoto3Package "efs" "1.44.14"
+      "sha256-injCHoUrsWs6ugMngUVqzqPCxJcSa0iFPLITI5YEbI4=";
 
   mypy-boto3-eks =
     buildMypyBoto3Package "eks" "1.44.0"
