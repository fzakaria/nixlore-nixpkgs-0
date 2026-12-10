From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.4.9 -> 19.4.11
Date: Thu, 10 Dec 2026 16:36:45 +0000
Message-ID: <600411.patch.e17bc06d7a8f@nixpkgs.nixlore.dev>
In-Reply-To: <600411@nixpkgs.nixlore.dev>
References: <600411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600411/commits/e17bc06d7a8f084975de869dc6d57e4ea2dfdfe9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.9...v19.4.11

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.11
---
 pkgs/by-name/om/omp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 0914910afecb..6bc0faa08204 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.9";
+  version = "19.4.11";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zJj/R+18UlEyg1BL8lw6mJgPfhJKfV9oLgw5KHss2ok=";
+    hash = "sha256-DURWF6BTd60fxkcN963qKvMK4PL97qTgUAslVUo1dHs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-QPPXijrCVURQjUqXZBUVf6C/N+urgpjkhoU/pd89zHI=";
+    hash = "sha256-xzZgw5xY92NKecE7rbLJ0XNearLzfEnLuPLbkP/Q+CI=";
   };
 
   postPatch = ''
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-5UbgYhHncS16QrGnWEW8/9LL5sQsy7W+tMQD/HEvdoo=";
+    outputHash = "sha256-aPUsOs+XL4T9HQLUL+XSbh1oh0l7/8YyCCYvZZdS1CU=";
     outputHashMode = "recursive";
   };
 
