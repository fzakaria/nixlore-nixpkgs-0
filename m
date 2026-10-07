From: "Teamofeyy" <timarnd06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lookapp: 0.7.1 -> 0.7.2
Date: Wed, 07 Oct 2026 12:10:39 +0000
Message-ID: <571290.patch.af811268ad36@nixpkgs.nixlore.dev>
In-Reply-To: <571290@nixpkgs.nixlore.dev>
References: <571290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571290/commits/af811268ad36e9fd2d9a8211e5b71465d03c21ba
X-GitHub-Login: Teamofeyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
index a5406ddf9a4f..c03bf0f3e101 100644
--- a/pkgs/by-name/lo/lookapp/package.nix
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -27,7 +27,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lookapp";
-  version = "0.7.1";
+  version = "0.7.2";
 
   __structuredAttrs = true;
 
@@ -35,13 +35,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunkka19xx";
     repo = "look";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o0ljBn4b2d+Mcelrx4Zr4RdwozYt3fB1e7kEYCRtmgA=";
+    hash = "sha256-rfSuwSRD1mHpvi8wP+xZNaE4bsc6btMRxAM4q/314FU=";
   };
 
   cargoRoot = "apps/linows/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-dCeeUHbDQUBTTfJrwb7UOdxOdl6z6jSNm7GwH6BrYAQ=";
+  cargoHash = "sha256-U58By3qm5hr35oZjOChOHgf7LcrJy5VEAAjKz+vWdmw=";
 
   nativeBuildInputs = [
     copyDesktopItems
