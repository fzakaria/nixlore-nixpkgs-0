From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splayer-next: 1.2.0 -> 1.2.1
Date: Wed, 02 Dec 2026 02:21:05 +0000
Message-ID: <596378.patch.66aa081c7473@nixpkgs.nixlore.dev>
In-Reply-To: <596378@nixpkgs.nixlore.dev>
References: <596378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596378/commits/66aa081c7473cc6afff97643408f087e3b37c40c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splayer-next/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
index 398786e68054..ab5bd8879a8e 100644
--- a/pkgs/by-name/sp/splayer-next/package.nix
+++ b/pkgs/by-name/sp/splayer-next/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "splayer-next";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "SPlayer-Dev";
     repo = "SPlayer-Next";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0t16eXRb0B1We6m8Ks1+uPgD1mW19HztChEgq1oap1Q=";
+    hash = "sha256-oz48LLl+4PELTETjWiks7ezt8k2mOu++mqTRowjl+mo=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-LA1B96BjvaTHKFI1IxkNfnFAy2D9DgmRjKAegWkJtIw=";
+    hash = "sha256-2DjY+TM99LU6/FVYdeyo1gRoikc7AW50EHqo5Ij1UU4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       version
       src
       ;
-    hash = "sha256-9doP83tZlKM8Hsu+NHYOLLWq1RWFS+IGB2oOXwA4d2g=";
+    hash = "sha256-gBnaqrAJTxsRt+r1FYa9xuImiqi8ZlMr02k753lc1l4=";
   };
 
   nativeBuildInputs = [
