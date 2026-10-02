From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lookapp: 0.6.13 -> 0.7.1
Date: Fri, 02 Oct 2026 03:56:39 +0000
Message-ID: <569280.patch.fe275b4d20e6@nixpkgs.nixlore.dev>
In-Reply-To: <569280@nixpkgs.nixlore.dev>
References: <569280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569280/commits/fe275b4d20e6fa1fcf7c0d3c5a10ce19545c02be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
index bf5680abf0bc..a5406ddf9a4f 100644
--- a/pkgs/by-name/lo/lookapp/package.nix
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -27,7 +27,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lookapp";
-  version = "0.6.13";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -35,13 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunkka19xx";
     repo = "look";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rfSuwSRD1mHpvi8wP+xZNaE4bsc6btMRxAM4q/314FU=";
+    hash = "sha256-o0ljBn4b2d+Mcelrx4Zr4RdwozYt3fB1e7kEYCRtmgA=";
   };
 
   cargoRoot = "apps/linows/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-U58By3qm5hr35oZjOChOHgf7LcrJy5VEAAjKz+vWdmw=";
+  cargoHash = "sha256-dCeeUHbDQUBTTfJrwb7UOdxOdl6z6jSNm7GwH6BrYAQ=";
 
   nativeBuildInputs = [
     copyDesktopItems
