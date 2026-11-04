From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dux-gop: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 08:24:54 +0000
Message-ID: <583093.patch.dbdd7225e477@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093/commits/dbdd7225e4779b4dbe9b2a6776b99e5b5d20d4b2
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-gop/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/dux-gop/package.nix b/pkgs/by-name/du/dux-gop/package.nix
index ebaa56d5b4a6..efc924964f28 100644
--- a/pkgs/by-name/du/dux-gop/package.nix
+++ b/pkgs/by-name/du/dux-gop/package.nix
@@ -1,14 +1,14 @@
 {
   lib,
-  buildGo127Module,
+  buildGoLatestModule,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   pname = "dux-gop";
-  version = "2.0.0";
+  version = "2.1.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-gop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GTDomQTBU132DVjqX/o3cZBo9ylUWLvUJ74PSlahgTo=";
+    hash = "sha256-NydB/H7I0X7msjRcEqMrFqw+Q299iqOTMp70xySDc5g=";
   };
 
-  vendorHash = "sha256-bVrNwxylrKkmDWdrw+G/yi3DgVdRZtOVn53HfmpXjJk=";
+  vendorHash = "sha256-ajtmBCQ4OdIpjOQeiL+hj3e6PL2Np4NLnMAcA1AsW/w=";
 
   ldflags = [
     "-w"
@@ -47,6 +47,6 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.mit;
     teams = [ lib.teams.duxlabs ];
     mainProgram = "dgop";
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
   };
 })
