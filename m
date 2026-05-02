From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: use nodejs_22 for frontend
Date: Sat, 02 May 2026 02:37:42 +0000
Message-ID: <515718.patch.8002d4c8c663@nixpkgs.nixlore.dev>
In-Reply-To: <515718@nixpkgs.nixlore.dev>
References: <515718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515718/commits/8002d4c8c6631283c325a423d8b78869c3d2a6f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses Node.js 22 in CI.

(cherry picked from commit 4f586a19d1f6eb2e1e82df384c0138a10cfab293)
---
 pkgs/by-name/ta/tandoor-recipes/frontend.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/frontend.nix b/pkgs/by-name/ta/tandoor-recipes/frontend.nix
index 7b529ec5be6f..a01c4189e8fb 100644
--- a/pkgs/by-name/ta/tandoor-recipes/frontend.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/frontend.nix
@@ -3,7 +3,7 @@
   fetchYarnDeps,
   fixup-yarn-lock,
   callPackage,
-  nodejs_20,
+  nodejs_22,
   yarn,
 }:
 let
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     fixup-yarn-lock
-    nodejs_20
-    (yarn.override { nodejs = nodejs_20; })
+    nodejs_22
+    (yarn.override { nodejs = nodejs_22; })
   ];
 
   configurePhase = ''
