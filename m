From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/87] mo-viewer: 1.7.0 -> 1.8.0
Date: Tue, 01 Dec 2026 15:28:15 +0000
Message-ID: <596149.patch.9c9a98ac32b3@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/9c9a98ac32b36cdc41a678f2d8090f6a07a65e7d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/k1LoW/mo/releases/tag/v1.8.0

Assisted-by: Pi-Bolt (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/mo/mo-viewer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mo-viewer/package.nix b/pkgs/by-name/mo/mo-viewer/package.nix
index 89c02e5e3b50..940fc7924741 100644
--- a/pkgs/by-name/mo/mo-viewer/package.nix
+++ b/pkgs/by-name/mo/mo-viewer/package.nix
@@ -16,13 +16,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mo-viewer";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "mo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EaL0dU4rR3Kg5tuOHgu3374EACqr4X9zrrJ+tn0LEbw=";
+    hash = "sha256-ITHJJT3xbA2HXwU2YVetyKlmNmlhwdFTiY0azH6Mgtk=";
   };
 
   frontend = stdenvNoCC.mkDerivation (finalFrontendAttrs: {
@@ -52,7 +52,7 @@ buildGoModule (finalAttrs: {
       sourceRoot = "${finalFrontendAttrs.src.name}/internal/frontend";
       pnpm = pnpm_10;
       fetcherVersion = 4;
-      hash = "sha256-onQyMpGWs+FQbKoPQQrm62ZcenKc7O6Pqiu2LqvZgpI=";
+      hash = "sha256-PpDGiEZXh5vjaiIZku4fInnu9xrdMyY4RYCkw0Eapa4=";
     };
 
     nativeBuildInputs = [
@@ -74,7 +74,7 @@ buildGoModule (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-b9jVZg4PByGyF/dLn9w2PT5lHsQMLdnx4jGloRj8EJo=";
+  vendorHash = "sha256-k5yOrB+3kVwC2DEJ63I+EycaT6BZPmkkRLixaDntETU=";
 
   preBuild = ''
     cp -r ${finalAttrs.frontend} internal/static/dist
