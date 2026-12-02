From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: 6.0.2 -> 6.1.0
Date: Wed, 02 Dec 2026 14:56:58 +0000
Message-ID: <596658.patch.593e5b5ca609@nixpkgs.nixlore.dev>
In-Reply-To: <596658@nixpkgs.nixlore.dev>
References: <596658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596658/commits/593e5b5ca60993b80245aa657c9d3007036eefe3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9977c59b79daefc8869ff2453050734f0e82ab93)
---
 pkgs/by-name/ne/newsflash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index 0d9b0912f0b9..a6e543552f4d 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -29,18 +29,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newsflash";
-  version = "6.0.2";
+  version = "6.1.0";
 
   src = fetchFromGitLab {
     owner = "news-flash";
     repo = "news_flash_gtk";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-9Q8XI8LvvpYk6Pt6hrvCPH9WB75jSix6la6AqImiJwY=";
+    hash = "sha256-g/AT3fNRjsqzD4mwRBtyLjG8jKmWEdOTwU4fgXnP7x0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-zDP4NLJillL1DplAs0v6pxcdTh2cVLgFPCugyH5OEsA=";
+    hash = "sha256-mSekk9oGYmfoKK61EYfXEI50+fBjeDyYd5ofRkF/9vM=";
   };
 
   postPatch = ''
