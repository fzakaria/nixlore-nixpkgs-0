From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.mypy-boto3-eks: 1.44.0 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:18 +0000
Message-ID: <596949.patch.4a425a23a629@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/4a425a23a6299504d4fd6006e4da52b1367026dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0694e19aa485..2a0ad2887af4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -467,8 +467,8 @@ in
       "sha256-injCHoUrsWs6ugMngUVqzqPCxJcSa0iFPLITI5YEbI4=";
 
   mypy-boto3-eks =
-    buildMypyBoto3Package "eks" "1.44.0"
-      "sha256-DcTzblXxztH32zFwlC4CAvvW+3MohILHqsQvKOq448k=";
+    buildMypyBoto3Package "eks" "1.44.17"
+      "sha256-rfgQCHEh7yhsevbPQ/+EHIsZx431IGOzUOdS31Pxu8E=";
 
   mypy-boto3-elastic-inference =
     buildMypyBoto3Package "elastic-inference" "1.36.0"
