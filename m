From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] zed-editor: 0.205.8 -> 0.205.9
Date: Thu, 25 Sep 2025 01:47:35 +0000
Message-ID: <445924.patch.61e8b6bfb6e5@nixpkgs.nixlore.dev>
In-Reply-To: <445924@nixpkgs.nixlore.dev>
References: <445924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445924/commits/61e8b6bfb6e597afd64b9f755e3d155c04c8f11e
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zed-industries/zed/releases/tag/v0.205.9
---
 pkgs/by-name/ze/zed-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index b04fc786b612..0460a1096fe3 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -99,7 +99,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "0.205.8";
+  version = "0.205.9";
 
   outputs = [
     "out"
@@ -112,7 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SgbmObtSzwoDVq1l5i8QjXPpWHelLQEfdNDOF/vQ2fg=";
+    hash = "sha256-CK298GxbdWptcwcy6Rx0KDbplSGjx+4+p/3msxZ9ocI=";
   };
 
   patches = [
@@ -143,7 +143,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         --replace-fail '$CARGO_ABOUT_VERSION' '${cargo-about.version}'
     '';
 
-  cargoHash = "sha256-siFou+gGj0EpHpvXzzJWnSyM4DTbRmLx8i12NVimmhU=";
+  cargoHash = "sha256-R7CDgUHvn59uVHc+nASRA6hgmQhsSZNoNaGqgpzULFM=";
 
   nativeBuildInputs = [
     cmake
