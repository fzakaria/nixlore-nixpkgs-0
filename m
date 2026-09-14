From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.65.0 -> 3.69.0
Date: Mon, 14 Sep 2026 09:44:33 +0000
Message-ID: <563150.patch.742cbed8ec8e@nixpkgs.nixlore.dev>
In-Reply-To: <563150@nixpkgs.nixlore.dev>
References: <563150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563150/commits/742cbed8ec8e35989fc9dc1c1baffcabd73a10dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eed960938113bc5b2c1f6d28ff1fef648997cc26)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 975358dc5a60..a07034011556 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.65.0";
+  version = "3.69.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-a6gPbu9HsTTd5nIn2Ydj2CNv6Pg8NLpDhMr2B/pG8Go=";
+    hash = "sha256-a8LuI+uTXB0rUsaVSN/oUOWjD4zv3N0GxF/TVoHRZpM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-WpKjPSCXcP2L/yK8S3L6zxbobxX6blNbWh1dZBeKL58=";
+  npmDepsHash = "sha256-wT9rxNXr+KBGxxpMV26Xj0D4d8vT+OXO2A4RgDV8mCY=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
