From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 20.1.0 -> 20.2.0
Date: Sun, 29 Nov 2026 09:02:07 +0000
Message-ID: <594952.patch.27225645d66a@nixpkgs.nixlore.dev>
In-Reply-To: <594952@nixpkgs.nixlore.dev>
References: <594952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594952/commits/27225645d66a1afb1d9be5c89282e97e84009166
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/super-productivity/super-productivity/compare/v20.1.0...v20.2.0
---
 pkgs/by-name/su/super-productivity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 7fad6a620bd7..81d6650f88de 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "20.1.0";
+  version = "20.2.0";
 
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w6vPWekIHow9if1pULoqEezTK7tvp5xGQ3XGLzBVCmU=";
+    hash = "sha256-zz8wjd8mZkq6bHUpWaeKHCiOvpaZ8kU9FyeMU0RQa+4=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -72,7 +72,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-0W7LWxsyQQ/qtmD6pPgL7K27ayTR2xFWltqG0mN3bDQ=";
+      hash = "sha256-g+hJS1jEKMwtrZmfgVu4gYVWGt8x1OKhRZRpvib3e8s=";
     }
   );
 
