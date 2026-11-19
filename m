From: "Henri Peurasaari" <henri.peurasaari@alumni.helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raphael-xiv: 2.9.2 -> 2.9.3
Date: Thu, 19 Nov 2026 09:49:11 +0000
Message-ID: <590311.patch.1211c5267b56@nixpkgs.nixlore.dev>
In-Reply-To: <590311@nixpkgs.nixlore.dev>
References: <590311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590311/commits/1211c5267b56002a07be1be878cefd5fceead11e
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KonaeAkira/raphael-rs/releases/tag/v0.29.3
---
 pkgs/by-name/ra/raphael-xiv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raphael-xiv/package.nix b/pkgs/by-name/ra/raphael-xiv/package.nix
index b5d809d3556a..1a3cde4b07c7 100644
--- a/pkgs/by-name/ra/raphael-xiv/package.nix
+++ b/pkgs/by-name/ra/raphael-xiv/package.nix
@@ -18,16 +18,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raphael-xiv";
-  version = "0.29.2";
+  version = "0.29.3";
 
   src = fetchFromGitHub {
     owner = "KonaeAkira";
     repo = "raphael-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NYxm/Yzjk25wDs+BniknOjT4g5E9hEcH3C3PLYzWHtM=";
+    hash = "sha256-Xo/2aYuOhyPGOOlTnfSq0VrynyTOg6JtT36e44R1J8U=";
   };
 
-  cargoHash = "sha256-FjmKmC6yggzSXGY9ykojFoat9jd5ZPXDoM9uOEC3gTg=";
+  cargoHash = "sha256-5U59PuVnJZgDokVJB9WNhImCCmXaj3ca8jB+m4v2SFo=";
 
   nativeBuildInputs = [
     copyDesktopItems
