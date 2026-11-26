From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.6 -> 1.0.7
Date: Thu, 26 Nov 2026 15:53:17 +0000
Message-ID: <593700.patch.7c33acf06867@nixpkgs.nixlore.dev>
In-Reply-To: <593700@nixpkgs.nixlore.dev>
References: <593700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593700/commits/7c33acf06867f437b5e6f0b078f56c1a12d55926
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rustfs/rustfs/releases/tag/1.0.7
---
 pkgs/by-name/ru/rustfs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 14fce238ffbc..36838125f5f3 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -21,7 +21,7 @@ let
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.41";
+    version = "0.1.44";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -29,14 +29,14 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-x42ATbrIhK2dV2vI80Uiao7PFnIBcDE5l3OgkJm/dq4=";
+      hash = "sha256-On6/u6MpKhM8ZAp6I8En51mKISXDxqMlD48phBUVKNo=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-TWEoCDz0XNCEIk7f27KHHjqFRsKthLbvcumhVVU2dIw=";
+      hash = "sha256-eSgTflo5B+3NpYWUo2P2JtbrObs+YUAQeNGMYxIvN3Y=";
     };
 
     nativeBuildInputs = [
@@ -58,14 +58,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.6";
+  version = "1.0.7";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-QggJsZgmjXs8n10rbS1UgepUJjNdJnGZx8SaeVTqtuE=";
+    hash = "sha256-1EhpIpNsi/1yG3t5mjW4d3y7CiEzlMEHuubniM49N/I=";
   };
 
   postPatch = ''
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-KFnkCQojiqVIv8K7EoSVWu8mpmDjLtl1ZJHbTVHkk98=";
+  cargoHash = "sha256-NFA4sFA+NpH1Qx2U0x/ThRHg34oPYvM9IddOvoip8X4=";
 
   nativeBuildInputs = [
     pkg-config
