From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.69.0 -> 3.72.0
Date: Thu, 24 Sep 2026 19:25:14 +0000
Message-ID: <566608.patch.34160f4f4153@nixpkgs.nixlore.dev>
In-Reply-To: <566608@nixpkgs.nixlore.dev>
References: <566608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566608/commits/34160f4f4153cdfe3a2378cf93978eaa8880fab1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3cdc7a2cf9528bb333c5d244c7b53a5dd04615b)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index a07034011556..f7a4a2d5c511 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.69.0";
+  version = "3.72.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-a8LuI+uTXB0rUsaVSN/oUOWjD4zv3N0GxF/TVoHRZpM=";
+    hash = "sha256-yRYEmM4UGZwr/rnMu+1xmq8BN+wpBob8DCmtgsMKwIg=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-wT9rxNXr+KBGxxpMV26Xj0D4d8vT+OXO2A4RgDV8mCY=";
+  npmDepsHash = "sha256-TaBlIzA4/EUml3+W5KJMMN2ZsySaASJUmC6bhAJ2SL0=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
