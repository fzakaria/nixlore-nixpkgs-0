From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b3sum: 1.8.7 -> 1.8.9
Date: Fri, 27 Nov 2026 00:05:26 +0000
Message-ID: <593914.patch.b55e9520d1c6@nixpkgs.nixlore.dev>
In-Reply-To: <593914@nixpkgs.nixlore.dev>
References: <593914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593914/commits/b55e9520d1c6e12a7ca91c2937719cd51983d5b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b3/b3sum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/b3/b3sum/package.nix b/pkgs/by-name/b3/b3sum/package.nix
index 8ce0245674b0..6533723b322e 100644
--- a/pkgs/by-name/b3/b3sum/package.nix
+++ b/pkgs/by-name/b3/b3sum/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "b3sum";
-  version = "1.8.7";
+  version = "1.8.9";
 
   src = fetchCrate {
     inherit (finalAttrs) version pname;
-    hash = "sha256-ZShgvrxccsaLXKl0wMF5GfpRzjlBi/ideUQSW+nQg5k=";
+    hash = "sha256-C3fMCw01Eqvks1jBv0g+MuGXFN2enkVnTj+SXdU3RiA=";
   };
 
-  cargoHash = "sha256-aPFihFEmGDkAAd5fLcHQ0elpOR+KOmhZi28QxR7aQ8Q=";
+  cargoHash = "sha256-GBQJ0FASi7gMk0TasN9DCRFZgWulF0oAy3s8xIRNPSs=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
