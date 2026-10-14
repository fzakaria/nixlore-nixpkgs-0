From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cline: 3.0.68 -> 3.0.71
Date: Wed, 14 Oct 2026 15:30:13 +0000
Message-ID: <574038.patch.6919d256b0fe@nixpkgs.nixlore.dev>
In-Reply-To: <574038@nixpkgs.nixlore.dev>
References: <574038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574038/commits/6919d256b0fe7eb93dce74146e5240b78b150287
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
index f296e4e8dcf2..9978058c3fac 100644
--- a/pkgs/by-name/cl/cline/package.nix
+++ b/pkgs/by-name/cl/cline/package.nix
@@ -70,7 +70,7 @@ let
       # paths from the source it was built from.
       dontFixup = true;
 
-      outputHash = "sha256-vHd1Uh5JUa+LgPyToRfWkpfgz+Y3JFWNvlHYEEQF2Dc=";
+      outputHash = "sha256-gzpP4gjaiPhEEBmHrclhqDWNXJqqLpIZECDBPNA5b7s=";
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
     };
@@ -83,7 +83,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cline";
-  version = "3.0.68";
+  version = "3.0.71";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -92,7 +92,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "cline";
     repo = "cline";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-Codwrt9ByARSal/A7UrtUG0edyHl9ePDzVYMALyf+1s=";
+    hash = "sha256-2wYMBHZQwzW+C94HYfiaxvzB8p10GkM195ewU9U8FkY=";
   };
 
   node_modules = nodeModules finalAttrs;
