From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] parca: 0.29.1 -> 0.30.0
Date: Thu, 05 Feb 2026 16:51:25 +0000
Message-ID: <487343.patch.aa9ee7bd08a8@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/aa9ee7bd08a8f83f11feb1d4ab28a20dbdbfab3f
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parca/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parca/package.nix b/pkgs/by-name/pa/parca/package.nix
index 99ebfefe46d7..5ad25dd42c41 100644
--- a/pkgs/by-name/pa/parca/package.nix
+++ b/pkgs/by-name/pa/parca/package.nix
@@ -10,13 +10,13 @@
   stdenv,
 }:
 let
-  version = "0.29.1";
+  version = "0.30.0";
 
   parca-src = fetchFromGitHub {
     owner = "parca-dev";
     repo = "parca";
     tag = "v${version}";
-    hash = "sha256-bhm5wcQ5Wn/GmweJ3zqFGl1LLDDN1DNw1J95GZg2lwQ=";
+    hash = "sha256-LSG8gHaN7wWPHzvbtK05xdDFjntGU5H4GaeRI99H+zI=";
   };
 
   ui = stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ let
       inherit (finalAttrs) pname src version;
       pnpm = pnpm_10;
       fetcherVersion = 4;
-      hash = "sha256-oBHe6X1/9KakizfK4jIIcaxvmNtSzdsOJRm3LnIGrHs=";
+      hash = "sha256-1w1kY6anebmXs8Xg4nIx3OeYwWWWF3rfqgdTdMaRSPg=";
     };
 
     nativeBuildInputs = [
@@ -61,7 +61,7 @@ buildGoModule rec {
   pname = "parca";
   src = parca-src;
 
-  vendorHash = "sha256-WpUgk5L3TIOPx4nt4TzTQOWOfF9uGzXV3Id7r+fD118=";
+  vendorHash = "sha256-j7xQ+9yUDSMdCuBcMtjITUBd09FhlMODvVA4k5SeDgk=";
 
   ldflags = [
     "-X=main.version=${version}"
