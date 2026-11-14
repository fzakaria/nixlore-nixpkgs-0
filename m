From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 18.18.9 -> 18.20.1
Date: Sat, 14 Nov 2026 20:01:54 +0000
Message-ID: <588323.patch.6949eeee0250@nixpkgs.nixlore.dev>
In-Reply-To: <588323@nixpkgs.nixlore.dev>
References: <588323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588323/commits/6949eeee02501373efa1e24082cec88922ac4358
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v18.20.1
---
 pkgs/by-name/om/omp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 46a250b5f48f..efbd93093945 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -34,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "18.18.9";
+  version = "18.20.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WnpsLK9ZEPKdc63aTTWulUAGwgkIriZkD96C/IARjxo=";
+    hash = "sha256-yKR9Ea1akoGhpQVFz5IZXscn38UrpCtKgowHn8GKznk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-3UF2xFxWWvSp5PuUb+tFJOusL63VH2EyM6PFHCTuvrU=";
+    hash = "sha256-vuhiah01WbJLFNA6GcJ3BgE9c+qX4sH8KeoG54j6tEQ=";
   };
 
   postPatch = ''
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-QHMZY+VSqfflE7N5B0xowLn6zAdqD/spjUm36XtUNwU=";
+    outputHash = "sha256-d2iDq5qn//H+0trNyvuIXCuAbgzUY5viVCFXtee5QiI=";
     outputHashMode = "recursive";
   };
 
