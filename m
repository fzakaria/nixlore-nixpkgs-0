From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.86.0 -> 3.93.0
Date: Wed, 28 Oct 2026 17:08:40 +0000
Message-ID: <580137.patch.8e6ee67a6867@nixpkgs.nixlore.dev>
In-Reply-To: <580137@nixpkgs.nixlore.dev>
References: <580137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580137/commits/8e6ee67a6867f1f3f11409c66bf130c5547ebf01
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c606813f28e3f466ce223cdc2329cf5460fafcb)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 9eb2629143fe..d2ff58719006 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.86.0";
+  version = "3.93.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-HZ5nGH4iOPZWqGmOqioEaV4hcd+K4Aexc4IWoIr1IDs=";
+    hash = "sha256-5ViGGHn8l/LNKrs4Lc7OckWBqj/rWl1HkSPdN2ncrLQ=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-ohpGshxAfAFcDCV8mCrvFOwwY5ozSjf0u/Lab0BQ6rU=";
+  npmDepsHash = "sha256-KzRn768ygEE5KOF758lqy4E9wrkH9i3wNLxJLPa7r2w=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
