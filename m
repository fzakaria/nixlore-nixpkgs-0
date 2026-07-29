From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.boto3: 1.42.31 -> 1.43.56
Date: Wed, 29 Jul 2026 22:54:12 +0000
Message-ID: <547241.patch.b14138539d17@nixpkgs.nixlore.dev>
In-Reply-To: <547241@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241/commits/b14138539d1756a6985d3a1e90af2935622a5a90
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index 5bd1742aafb9..50a9540c5f2c 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "boto";
     repo = "boto3";
     tag = finalAttrs.version;
-    hash = "sha256-fzwVxbn4+5zkcAKQ9+bEbNSdwcPKZqsNIJZPqhV+n8w=";
+    hash = "sha256-S5ukVIBdOckaCN3qIr9vABMl2g7LMq4WyoiG8h4qwws=";
   };
 
   build-system = [
