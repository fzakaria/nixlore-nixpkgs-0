From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] super-productivity: 20.0.0 -> 20.1.0
Date: Sun, 22 Nov 2026 08:20:02 +0000
Message-ID: <591637.patch.c4f990019cde@nixpkgs.nixlore.dev>
In-Reply-To: <591637@nixpkgs.nixlore.dev>
References: <591637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591637/commits/c4f990019cdebc64b53dc3747e8018fbebe61728
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.3
---
 pkgs/by-name/su/super-productivity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 5bfa61c44b5b..0907d8f0c7e1 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "20.0.0";
+  version = "20.1.0";
 
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EWABP8wTr/dJbQhugyEa8a3KE+qbxbbi9CBLm2o8ERE=";
+    hash = "sha256-w6vPWekIHow9if1pULoqEezTK7tvp5xGQ3XGLzBVCmU=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -71,7 +71,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-4QvCAjQ6B2J5Ln5JVS7olS4HdLs1mFoM3EQzIh/5Fio=";
+      hash = "sha256-0W7LWxsyQQ/qtmD6pPgL7K27ayTR2xFWltqG0mN3bDQ=";
     }
   );
 
