From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ergogen: 4.1.0 -> 4.2.1
Date: Sat, 08 Nov 2025 16:39:03 +0000
Message-ID: <459802.patch.849bca5cab5f@nixpkgs.nixlore.dev>
In-Reply-To: <459802@nixpkgs.nixlore.dev>
References: <459802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459802/commits/849bca5cab5f550470546f242ff2c3c9df4e6d38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergogen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/er/ergogen/package.nix b/pkgs/by-name/er/ergogen/package.nix
index 9bac4ed8380d..2dfc6400de20 100644
--- a/pkgs/by-name/er/ergogen/package.nix
+++ b/pkgs/by-name/er/ergogen/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ergogen";
-  version = "4.1.0";
+  version = "4.2.1";
 
   forceGitDeps = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "ergogen";
     repo = "ergogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y4Ri5nLxbQ78LvyGARPxsvoZ9gSMxY14QuxZJg6Cu3Y=";
+    hash = "sha256-pddohqq08w/PpU3ZF3tCGSjUMLKnhCn/Db6WLKytjo0=";
   };
 
-  npmDepsHash = "sha256-BQbf/2lWLYnrSjwWjDo6QceFyR+J/vhDcVgCaytGfl0=";
+  npmDepsHash = "sha256-gSF4L4QiScW3ZaAm8QFCBGhbw7NhFe4gHWitN/OuQi4=";
 
   makeCacheWritable = true;
   dontNpmBuild = true;
