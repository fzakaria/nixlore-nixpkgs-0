From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.mypy-boto3-acm-pca: 1.44.1 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:14 +0000
Message-ID: <596949.patch.0c8ad4a6ef4f@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/0c8ad4a6ef4ffad9f4f7feaaaa677e387ad7b20c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6db0647f10dd..5fc81b680880 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -55,8 +55,8 @@ in
       "sha256-88vT/LKzDnhu3pK5CIDfzibnpo+zDL91rjiXeecrHEg=";
 
   mypy-boto3-acm-pca =
-    buildMypyBoto3Package "acm-pca" "1.44.1"
-      "sha256-SQQ8z+MwFzC40ng1jLqrVNAayHGw8SaKG27Ld3VPPUQ=";
+    buildMypyBoto3Package "acm-pca" "1.44.17"
+      "sha256-RB4/wA8lKRmos8s7yf9UQDNbgHEpZhhrDTn3HLvZyzg=";
 
   mypy-boto3-amp =
     buildMypyBoto3Package "amp" "1.44.0"
