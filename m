From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python312Packages.mypy-boto3-lightsail: 1.39.0 -> 1.40.0
Date: Fri, 01 Aug 2025 19:22:13 +0000
Message-ID: <430197.patch.f9712e3e15d1@nixpkgs.nixlore.dev>
In-Reply-To: <430197@nixpkgs.nixlore.dev>
References: <430197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430197/commits/f9712e3e15d18fc9c3481b061eccafc9b67611ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3f7b65fa5af4..5a6651e8b693 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -802,8 +802,8 @@ rec {
       "sha256-Skch80b9xDgcLwq2CGrS8xEhKZPEMJGT6qB9f0Z5XwY=";
 
   mypy-boto3-lightsail =
-    buildMypyBoto3Package "lightsail" "1.39.0"
-      "sha256-nKniYx8pYpGOA4Zz560MDdcLWkV2lULW99ur+gSg0YY=";
+    buildMypyBoto3Package "lightsail" "1.40.0"
+      "sha256-uUQ1OmrXriVMWYxXneBusgAGW69GqWH+46NNesBVFus=";
 
   mypy-boto3-location =
     buildMypyBoto3Package "location" "1.39.16"
