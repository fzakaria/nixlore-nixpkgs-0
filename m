From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gale: 1.23.2 -> 1.23.3
Date: Thu, 05 Nov 2026 05:25:42 +0000
Message-ID: <583474.patch.22bf9738461b@nixpkgs.nixlore.dev>
In-Reply-To: <583474@nixpkgs.nixlore.dev>
References: <583474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583474/commits/22bf9738461ba58855fc9c03185798d4f57e55c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 1a6e087d411d..7d2573452b72 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -38,13 +38,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gale";
-  version = "1.23.2";
+  version = "1.23.3";
 
   src = fetchFromGitHub {
     owner = "Kesomannen";
     repo = "gale";
     tag = finalAttrs.version;
-    hash = "sha256-+5dJglKw0aK2FuqqSYpRwo3eA/GA2ighLPTVN6pkTo0=";
+    hash = "sha256-Sbyw6WuToQgD9gCLFLOgLK3frNGdilnjT/+dmfFwYiE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-F23Bpkk0ujh4dFzp9tCNEdn/c9rk9IdVt5ipxzMOw+c=";
+  cargoHash = "sha256-zXnN7iCgDsASoHY32E8+agf03wySmm47cor+oBL1jUw=";
 
   checkFlags = [
     "--skip=config::bepinex::tests::check_from_string" # Fails a left == right check, even with left and right data being identical
