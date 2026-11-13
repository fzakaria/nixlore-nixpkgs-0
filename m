From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] radicle-desktop: 0.18.0 -> 0.19.0
Date: Fri, 13 Nov 2026 14:51:23 +0000
Message-ID: <587714.patch.be1797381b79@nixpkgs.nixlore.dev>
In-Reply-To: <587714@nixpkgs.nixlore.dev>
References: <587714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587714/commits/be1797381b79b9c1ee874bb3cf7f88fac43e2ddc
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 70f4c46f00fa..74a439618b7f 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -28,7 +28,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.18.0";
+  version = "0.19.0";
 
   __structuredAttrs = true;
 
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       git -C $out rev-parse --short HEAD > $out/.git_head
       rm -rf $out/.git
     '';
-    hash = "sha256-quxuiqp1PC4Dq0m91kqHvNclIhMau8hWtA599OmbZyo=";
+    hash = "sha256-baGrmj9XpqINTTxp0SxQGmucIEdM3dpC5X0pP82jFqI=";
   };
 
   postPatch = ''
@@ -65,10 +65,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-Cz6HoYGzMhVRwPUbw6S7Dh7FwNEO3r2xj7L8k332ZnE=";
+    hash = "sha256-snCaZtx4PVot+zo7iH8mLBLEzoGEb+wCfpKzoygXzlU=";
   };
 
-  cargoHash = "sha256-Yt5MyWdVr5Ye0Pdh996pIyHFo/F68fEbQ7Suh634umw=";
+  cargoHash = "sha256-FhbXqjG5J3wfsN/XTyrhXa2ToYO3QcpWia5WvACikw4=";
 
   cargoRoot = "desktop";
   buildAndTestSubdir = "desktop";
