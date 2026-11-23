From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuicr: 0.29.0 -> 0.30.0
Date: Mon, 23 Nov 2026 13:10:12 +0000
Message-ID: <592117.patch.ccd31fdbeda1@nixpkgs.nixlore.dev>
In-Reply-To: <592117@nixpkgs.nixlore.dev>
References: <592117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592117/commits/ccd31fdbeda19837d02e59c1aa085df9c0863c92
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agavra/tuicr/compare/v0.29.0...v0.30.0

Changelog: https://github.com/agavra/tuicr/blob/v0.30.0/CHANGELOG.md
---
 pkgs/by-name/tu/tuicr/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
index 3aa271d9ae27..7d506d26f1e0 100644
--- a/pkgs/by-name/tu/tuicr/package.nix
+++ b/pkgs/by-name/tu/tuicr/package.nix
@@ -8,11 +8,12 @@
   nix-update-script,
   oniguruma,
   pkg-config,
+  ps,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuicr";
-  version = "0.29.0";
+  version = "0.30.0";
 
   __structuredAttrs = true;
 
@@ -20,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "agavra";
     repo = "tuicr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cCauvjBAwMC3r4OqLObDJ1DtVNEcmMB+6A1UFadEMVY=";
+    hash = "sha256-NmQGLpZrwaI0jEz6Nj7y7E5bLfM6cXVS2ASM+p3Iusw=";
   };
 
-  cargoHash = "sha256-DLlLJQJ/KpcDIyiF97ts5z7FGxnMnF5rSzzDBD68TFk=";
+  cargoHash = "sha256-bAHBnC0AmlETp262/Wx9INBv9QX7WUw6c3tXQ3K8x5s=";
 
   buildInputs = [
     libgit2
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
+    ps
   ];
 
   checkFlags = [
