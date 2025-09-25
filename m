From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] zed-editor: 0.206.7 -> 0.207.3
Date: Thu, 25 Sep 2025 01:47:38 +0000
Message-ID: <445924.patch.09f5a79520a0@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/09f5a79520a0e7f8b0cf2f93d99b36e4be368777
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.207.3
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 7cbc1d6cdffa..cc4e3647ae78 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.206.7";
+  version = "0.207.3";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dRofDAfg/s64pT+OlNbWs1fC9Rzow5WEkaCDmJ1s1kM=";
+    hash = "sha256-GvpdQvjXi61mCJeoAPZDRYcPAjDKlAvRu9mkvqCenaI=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-kIiaGdqo70Ok5b4daVyOqa4If/47GDRvdFGZfaT0R5A=";
+  cargoHash = "sha256-ChwzqOaPkQj4PCBiKPpuw+JfMiY3ajgmFc37/frUUKE=";
 
   nativeBuildInputs = [
     cmake
