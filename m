From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repath-studio: 0.4.27 -> 0.4.28
Date: Mon, 02 Nov 2026 09:57:28 +0000
Message-ID: <582169.patch.835b49df56c9@nixpkgs.nixlore.dev>
In-Reply-To: <582169@nixpkgs.nixlore.dev>
References: <582169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582169/commits/835b49df56c9c10aebaf8b6e89c7844874c32aca
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/repath-studio/repath-studio/releases/tag/v0.4.28
Diff: https://github.com/repath-studio/repath-studio/compare/v0.4.27...v0.4.28

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/repath-studio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 59abdbe8ed99..76ef144e8315 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -60,13 +60,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.27";
+  version = "0.4.28";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jjx5vz7k6koSftw3oPHHAWVjwz+wZ1Jdc3cLZcmbjHI=";
+    hash = "sha256-w9GAr+M+9m70ad1zflIQtfIklzu9gpH60Q8BJRSrF/A=";
   };
 
   patches = [
@@ -82,7 +82,7 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-l43osku0AiJo1s8x4ze/SFO1L2G/rN0Iw4A+tv7+zc4=";
+  npmDepsHash = "sha256-PJv7JXqjvY+BKvjRR5unANvNaGqib24Xy/eaMVZF5rc=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithHome
@@ -259,7 +259,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-Q9O7vZtpxL/JaV2gVNdmZJg3X4uJoUNFdrnDCZF/KUs=";
+      outputHash = "sha256-j5SIIcAAyMh8nHbeEilHE+WFFy6oB5ifDTBJsBLYt0c=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
