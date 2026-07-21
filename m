From: "Cal" <acc@calrichards.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpantom-lsp: 0.8.0 -> 0.9.0
Date: Tue, 21 Jul 2026 10:53:42 +0000
Message-ID: <544145.patch.6617623b017c@nixpkgs.nixlore.dev>
In-Reply-To: <544145@nixpkgs.nixlore.dev>
References: <544145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544145/commits/6617623b017c6a9e05595b1054dae2a54cd26650
X-GitHub-Login: caliguIa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpantom-lsp/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
index 3958930ba315..f025969d93c8 100644
--- a/pkgs/by-name/ph/phpantom-lsp/package.nix
+++ b/pkgs/by-name/ph/phpantom-lsp/package.nix
@@ -6,19 +6,17 @@
   _experimental-update-script-combinators,
   nix-update-script,
 }:
-
 let
   stubsSrc = fetchFromGitHub {
     owner = "JetBrains";
     repo = "phpstorm-stubs";
-    rev = "517b9ad1adaf2c5453c00ec2fbb02d192a4a9b6c";
-    hash = "sha256-IDWAuy301avfTF/E7Mby2JQQtIr/gnN5flZ3uctUpus=";
+    rev = "f6dd2dd35d99fb774251a83555fe07bf2109d57e";
+    hash = "sha256-H9Td/yi9Um0Z9ifxZdh74bvGCMVSC+MA1OHrtbGD8vE=";
   };
 in
-
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "phpantom-lsp";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
 
@@ -26,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AJenbo";
     repo = "phpantom_lsp";
     tag = finalAttrs.version;
-    hash = "sha256-00NAiPm3qqxyS1u1GPpJlgnBlUjDx9VmjK6oOwH8kcU=";
+    hash = "sha256-euWaFH40VHefZewUcKvsLwwHZP+GwfTN8kfuAkaABB8=";
   };
 
   postPatch = ''
@@ -38,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       > stubs/jetbrains/phpstorm-stubs/.commit
   '';
 
-  cargoHash = "sha256-FyMI8Kb3QUD8Jui9k7vayMcQC+KWL8sZi3A05NPbXsg=";
+  cargoHash = "sha256-2MIJxVRqyCv5HzCwY1s+rCp1A4vFRsyAEEuyIEegZMA=";
 
   checkFlags = [
     "--test"
