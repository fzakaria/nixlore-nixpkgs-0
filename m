From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier: use pnpm_10
Date: Sat, 11 Jul 2026 23:16:19 +0000
Message-ID: <540892.patch.c69e8838a97e@nixpkgs.nixlore.dev>
In-Reply-To: <540892@nixpkgs.nixlore.dev>
References: <540892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540892/commits/c69e8838a97e0e3f4f53dab354bcd4ab9b42b2d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This _should_ address issue #529285 notice that pnpm_9 is EoL

Co-authored-by: Victor Engmark <victor@engmark.name>
(cherry picked from commit 94b4fde482a48b8eeae984f8cfc0e9550f4c45da)
---
 pkgs/by-name/pr/prettier/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 0f071d92102a..1baf32402fea 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -6,7 +6,7 @@
   makeBinaryWrapper,
   nodejs,
   pnpmConfigHook,
-  pnpm_9,
+  pnpm_10,
   stdenv,
   versionCheckHook,
   yarn-berry,
@@ -87,7 +87,7 @@ let
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_9
+      pnpm_10
     ];
 
     patches = [
@@ -102,9 +102,9 @@ let
         patches
         ;
 
-      pnpm = pnpm_9;
+      pnpm = pnpm_10;
       fetcherVersion = 3;
-      hash = "sha256-WPsVL05rVku2YSbfjHX4/BoFM+qvIm4sZip7pISg0vA=";
+      hash = "sha256-S9d89o5GNUGLoc9SBe58qKmbPEdGj3PEnQN+eADG4SU=";
     };
 
     buildPhase = ''
