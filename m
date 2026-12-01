From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: 6.7.9 -> 6.7.14
Date: Tue, 01 Dec 2026 16:25:27 +0000
Message-ID: <596166.patch.9ddb30f52aef@nixpkgs.nixlore.dev>
In-Reply-To: <596166@nixpkgs.nixlore.dev>
References: <596166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596166/commits/9ddb30f52aefcded1d64709c0acf9eca94f28974
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57a98ed017ab1d057f85c9e93046ec1e17e24067)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 4fd5e6a683b0..216cdd4cd523 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   php = php85;
-  version = "6.7.9";
+  version = "6.7.14";
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
@@ -21,7 +21,7 @@ let
     inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-8RU9THqtQSIkOawWztgS7Bjn48V6EejHLDW1jmO3B7U=";
+    hash = "sha256-NUhcRzX+P9PLFiWSrdLa02uPq4AIoukauoo+SfDysAE=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "firefly-iii";
     repo = "firefly-iii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZKzYPD8LTGQmvm8gw0lDopVho1JR5AETqx5BeP5nuUo=";
+    hash = "sha256-ueB6AXtV7RiEF0kcaRzXxEaUuA8H1qU0swSoWcobTSc=";
   };
 
   buildInputs = [ php ];
@@ -51,13 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     composerStrictValidation = true;
     strictDeps = true;
-    vendorHash = "sha256-Tiai4fx7cZyoF5zU7avC+FUVKCXT9XlXdjQuLg/hRrY=";
+    vendorHash = "sha256-0juMVHFPy+AZtTUYHFRUJBHf00bCuQHT2MTG1TcVcYE=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    hash = "sha256-GcqN16qIfAQYaqc/rzfV0wiZQRgrd2Ch/PkgGa/NCRc=";
+    hash = "sha256-Pjh39ALj+g123xjtS4SL9BgK28t3lziaHeuSdhAJGw0=";
   };
 
   preInstall = ''
