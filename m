From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-graph: 0.9.0 -> 0.9.1
Date: Wed, 02 Dec 2026 08:49:15 +0000
Message-ID: <596504.patch.86ec54e1e65c@nixpkgs.nixlore.dev>
In-Reply-To: <596504@nixpkgs.nixlore.dev>
References: <596504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596504/commits/86ec54e1e65cf522193f5de0093f823aed7ef5ac
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/git-bahn/git-graph/compare/v0.9.0...v0.9.1
---
 pkgs/by-name/gi/git-graph/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-graph/package.nix b/pkgs/by-name/gi/git-graph/package.nix
index 1a4f4f5c183f..4572db5cdd4f 100644
--- a/pkgs/by-name/gi/git-graph/package.nix
+++ b/pkgs/by-name/gi/git-graph/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-graph";
-  version = "0.9.0";
+  version = "0.9.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "git-bahn";
     repo = "git-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ikgrnASmdcsrm+PvehVLqsR2Ss+83nyoAncEE5ubdWA=";
+    hash = "sha256-6p3hPOAqGDufDHG9oi2BdxtqB/g5ecl9gpZxAY6bTV8=";
   };
 
-  cargoHash = "sha256-MgOfBhEiOnEYnzJQ6/+XVjGqc66UqTHRyn1HHDtVPZE=";
+  cargoHash = "sha256-bR5urq8sLBqH6NekQmk3qCAGHl8IrSdv1NaFX1bkizk=";
 
   env.LIBGIT2_NO_VENDOR = 1;
 
