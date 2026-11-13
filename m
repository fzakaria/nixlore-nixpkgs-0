From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neocmakelsp: 0.11.2 -> 0.12.0
Date: Fri, 13 Nov 2026 16:11:59 +0000
Message-ID: <587747.patch.2fb496b96273@nixpkgs.nixlore.dev>
In-Reply-To: <587747@nixpkgs.nixlore.dev>
References: <587747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587747/commits/2fb496b9627313d91300624af7dad875a5612a8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neocmakelsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/neocmakelsp/package.nix b/pkgs/by-name/ne/neocmakelsp/package.nix
index d7a2acdf965f..fc5f2984e4cb 100644
--- a/pkgs/by-name/ne/neocmakelsp/package.nix
+++ b/pkgs/by-name/ne/neocmakelsp/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "neocmakelsp";
-  version = "0.11.2";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "neocmakelsp";
     repo = "neocmakelsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AgwrIdEh2w92hr9SFnpOnsR48yTyInkD/6uaWeGc0mQ=";
+    hash = "sha256-3S2Uz4WvuVik1tkavpmQq47nU9fiVWUFrQtVGe38I/Y=";
   };
 
-  cargoHash = "sha256-sZiGeo2OhnyvwwSd86WGVo3UAZKLQt2g9zBecBQLzrQ=";
+  cargoHash = "sha256-V0r7uEGCRdkzD2X0VBP9zD7+s3+WQj+TuajGlZiK1DI=";
 
   nativeBuildInputs = [
     installShellFiles
