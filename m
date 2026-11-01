From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] js-beautify: 1.15.4 -> 2.0.3
Date: Sun, 01 Nov 2026 20:41:59 +0000
Message-ID: <581927.patch.551ab2cb9d68@nixpkgs.nixlore.dev>
In-Reply-To: <581927@nixpkgs.nixlore.dev>
References: <581927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581927/commits/551ab2cb9d6877fd3854a7fbb51435f44472dfb1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/beautifier/js-beautify/blob/v2.0.3/CHANGELOG.md

Note that 2.0.1 raised the minimum Node.js version to 22, and nixpkgs
ships a newer nodejs.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/js/js-beautify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/js-beautify/package.nix b/pkgs/by-name/js/js-beautify/package.nix
index ee2257e2a3c4..6ee25e440b84 100644
--- a/pkgs/by-name/js/js-beautify/package.nix
+++ b/pkgs/by-name/js/js-beautify/package.nix
@@ -8,13 +8,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "js-beautify";
-  version = "1.15.4";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "beautifier";
     repo = "js-beautify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7heFAt8ArwBox0R2UFAYyzqyARPLnVtlWmPr0txuxOM=";
+    hash = "sha256-Qp9ZYHEdWgjTwvnPScCQOId/SQU/d1z+75UY61Kj8kc=";
   };
 
   dontNpmBuild = true;
@@ -34,7 +34,7 @@ buildNpmPackage (finalAttrs: {
     runHook postBuild
   '';
 
-  npmDepsHash = "sha256-Tr8kYawvPBt+jC7SW8dnKJVWynQyOpKbRD8yd+qbvIs=";
+  npmDepsHash = "sha256-TyercBuuaZWVg+F89s90eOvDCMloDWPMnUQwoPG4Ixg=";
 
   passthru.updateScript = nix-update-script { };
 
