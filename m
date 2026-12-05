From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: 6.7.14 -> 6.7.15
Date: Sat, 05 Dec 2026 03:23:52 +0000
Message-ID: <597779.patch.607514c6f7e8@nixpkgs.nixlore.dev>
In-Reply-To: <597779@nixpkgs.nixlore.dev>
References: <597779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597779/commits/607514c6f7e83b253e4c66fed4629b26bb2737e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d26f5de2561cc342376859cb9a277afb9467de2)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 216cdd4cd523..36655e415405 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   php = php85;
-  version = "6.7.14";
+  version = "6.7.15";
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
@@ -21,7 +21,7 @@ let
     inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-NUhcRzX+P9PLFiWSrdLa02uPq4AIoukauoo+SfDysAE=";
+    hash = "sha256-3QaDC0UcV5E3oHEZMXHWTdc0vGOxWDmcWG/zQDqvJ9s=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "firefly-iii";
     repo = "firefly-iii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ueB6AXtV7RiEF0kcaRzXxEaUuA8H1qU0swSoWcobTSc=";
+    hash = "sha256-4MnoWUMfBdiS2/a/OyKCJwrRQLz1VhCu0ByQoUg9Ws4=";
   };
 
   buildInputs = [ php ];
@@ -51,13 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     composerStrictValidation = true;
     strictDeps = true;
-    vendorHash = "sha256-0juMVHFPy+AZtTUYHFRUJBHf00bCuQHT2MTG1TcVcYE=";
+    vendorHash = "sha256-b7rKtGEQxQvbF2p4uduEd/cN8z2muLGGosYlKqnib+4=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    hash = "sha256-Pjh39ALj+g123xjtS4SL9BgK28t3lziaHeuSdhAJGw0=";
+    hash = "sha256-I7O/2E13z3tekFNthf5y0we2vwcGB/gpw2+tfySZ6sM=";
   };
 
   preInstall = ''
