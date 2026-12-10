From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 20.1.0 -> 20.3.2
Date: Thu, 10 Dec 2026 12:46:00 +0000
Message-ID: <600332.patch.5f4e8481ea96@nixpkgs.nixlore.dev>
In-Reply-To: <600332@nixpkgs.nixlore.dev>
References: <600332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600332/commits/5f4e8481ea96a00083f596f492a5f98bfa79429e
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code:GPT-6.2
Assisted-by: Claude-Code:GLM-5.4
---
 pkgs/by-name/su/super-productivity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 7fad6a620bd7..7e343eaca07f 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "20.1.0";
+  version = "20.3.2";
 
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w6vPWekIHow9if1pULoqEezTK7tvp5xGQ3XGLzBVCmU=";
+    hash = "sha256-s1pTl3FoFH40BcDcoUf82jKfGzE4vdDPTMjLdi+UvI0=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -72,7 +72,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-0W7LWxsyQQ/qtmD6pPgL7K27ayTR2xFWltqG0mN3bDQ=";
+      hash = "sha256-a2/5s3sfFxe7XtL4B/O3YkAXGfR30RdHaYAGyekC3YA=";
     }
   );
 
