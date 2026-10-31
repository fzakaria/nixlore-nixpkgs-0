From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skim: 5.7.4 -> 5.9.0
Date: Sat, 31 Oct 2026 21:46:41 +0000
Message-ID: <581550.patch.ca270494c324@nixpkgs.nixlore.dev>
In-Reply-To: <581550@nixpkgs.nixlore.dev>
References: <581550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581550/commits/ca270494c32488777d7782256e798cc730d96e41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index c4b14dde1cf6..a5b90c07958b 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -12,7 +12,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "skim";
-  version = "5.7.4";
+  version = "5.9.0";
   __structuredAttrs = true;
 
   outputs = [
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "skim-rs";
     repo = "skim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C3PV1+zw8Cz8f0Z94eyR0knKjjcrvXVvNkcJVAozpM0=";
+    hash = "sha256-Vlj8RfKouWDUHOOW6L/kXitSsxcTvhmpGmo7rrW9zv8=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "expand('<sfile>:h:h')" "'$out'"
   '';
 
-  cargoHash = "sha256-v2b7wJ40bEGbaGU2AB0bNxdaQonURwWqxl6j4HZxdCc=";
+  cargoHash = "sha256-BBgrhqynqVYX2Tfytm7cN/wKHePblDqm79GEX8qyvgk=";
 
   nativeBuildInputs = [ installShellFiles ];
   nativeCheckInputs = [
