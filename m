From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcraft: 0.22.0 -> 0.24.1
Date: Wed, 11 Nov 2026 09:59:47 +0000
Message-ID: <586659.patch.fd514a84c469@nixpkgs.nixlore.dev>
In-Reply-To: <586659@nixpkgs.nixlore.dev>
References: <586659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586659/commits/fd514a84c469470eb9b682e240c7c250db271ede
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcraft/package.nix b/pkgs/by-name/ve/vectorcraft/package.nix
index a49832defb3c..fdf07b54a309 100644
--- a/pkgs/by-name/ve/vectorcraft/package.nix
+++ b/pkgs/by-name/ve/vectorcraft/package.nix
@@ -35,7 +35,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vectorcraft";
-  version = "0.22.0";
+  version = "0.24.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -44,10 +44,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "vectorcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Cb7wS6IxhGsQ8O4CdbjDJtYu8Z3NoHhUzxbRWziYYA=";
+    hash = "sha256-d6euwjY0zs+JW7hM2Sqgsb+nHoLps7JhmDCGo24elHc=";
   };
 
-  cargoHash = "sha256-wXaN0TDkhMT6SgOH5HO1NSVsvB3vT1bghEomOF3BYkc=";
+  cargoHash = "sha256-K5Pm4G+8alH0mtyu6kyWP7/wc+OPmI1JBp15wvBKsb0=";
 
   cargoBuildFlags = [
     "--package=vectorcraft"
