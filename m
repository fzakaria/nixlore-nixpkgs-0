From: "grizzlywer" <grizzlywer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] addonforge: update to 0.3.0-b18
Date: Sat, 24 Oct 2026 10:41:34 +0000
Message-ID: <578275.patch.17286e2e55be@nixpkgs.nixlore.dev>
In-Reply-To: <578275@nixpkgs.nixlore.dev>
References: <578275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578275/commits/17286e2e55be2a7daec1e47bb17baae07a82c0bf
X-GitHub-Login: Grizzlywer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/addonforge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/addonforge/package.nix b/pkgs/by-name/ad/addonforge/package.nix
index 65022f0ca88d..b5b8b7d7a306 100644
--- a/pkgs/by-name/ad/addonforge/package.nix
+++ b/pkgs/by-name/ad/addonforge/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "addonforge";
-  version = "0.3.0-b17";
+  version = "0.3.0-b18";
 
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Topher121";
     repo = "AddonForge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fSIluQj9RkXOhAyBj60E9Ns+tfe1J9nH5klfrLcbjKM=";
+    hash = "sha256-hAod8pVCJP/ytMm4oRj6srwb6xjGO4ceJgZvjMOmFcM=";
   };
 
   cargoHash = "sha256-CXtRuzhtnZcDTnkQB+onwm30gQRzTxVQGRp36l78iWc=";
