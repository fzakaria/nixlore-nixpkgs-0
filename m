From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] zed-editor: 0.207.3 -> 0.207.4
Date: Thu, 25 Sep 2025 01:47:39 +0000
Message-ID: <445924.patch.19ee7db27d84@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/19ee7db27d847835e9af79aca76773ee59d467f5
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.207.4
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index cc4e3647ae78..98108780d228 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.207.3";
+  version = "0.207.4";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GvpdQvjXi61mCJeoAPZDRYcPAjDKlAvRu9mkvqCenaI=";
+    hash = "sha256-IKACHMKHIyq8UuqWlA6U/cdCi+wrevZwl2CINSWmmRc=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-ChwzqOaPkQj4PCBiKPpuw+JfMiY3ajgmFc37/frUUKE=";
+  cargoHash = "sha256-z1mp4r/Is4jWMeEO3qwdDGVDVQ9wAsIJIg3FaMzaCfQ=";
 
   nativeBuildInputs = [
     cmake
