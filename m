From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cline: 3.0.71 -> 3.0.74
Date: Mon, 26 Oct 2026 15:38:07 +0000
Message-ID: <579278.patch.be485080bbf8@nixpkgs.nixlore.dev>
In-Reply-To: <579278@nixpkgs.nixlore.dev>
References: <579278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579278/commits/be485080bbf83955d9b9610ebe2650889a04ab95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cline/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
index 9978058c3fac..351d8013cf7f 100644
--- a/pkgs/by-name/cl/cline/package.nix
+++ b/pkgs/by-name/cl/cline/package.nix
@@ -70,7 +70,7 @@ let
       # paths from the source it was built from.
       dontFixup = true;
 
-      outputHash = "sha256-gzpP4gjaiPhEEBmHrclhqDWNXJqqLpIZECDBPNA5b7s=";
+      outputHash = "sha256-dVbQIed8hYhOl+/BTlEZtS+VyfhH3qBsrZgcisWlm0k=";
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
     };
@@ -83,7 +83,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cline";
-  version = "3.0.71";
+  version = "3.0.74";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -92,7 +92,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "cline";
     repo = "cline";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-2wYMBHZQwzW+C94HYfiaxvzB8p10GkM195ewU9U8FkY=";
+    hash = "sha256-9NuMX5Bt6kRe2UWISbiOKzlOI8Z6aN2sphMdQk1JFGA=";
   };
 
   node_modules = nodeModules finalAttrs;
