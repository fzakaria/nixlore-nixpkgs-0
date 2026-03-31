From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] art: drop unused ilmbase dependency
Date: Tue, 31 Mar 2026 21:31:29 +0000
Message-ID: <505471.patch.aacfecb4ec84@nixpkgs.nixlore.dev>
In-Reply-To: <505471@nixpkgs.nixlore.dev>
References: <505471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505471/commits/aacfecb4ec84530aa5661fe14fc04c0e6a9cc998
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses OpenEXR 3, which doesn't need it.
---
 pkgs/by-name/ar/art/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 93dd853dcb43..4e5ca00c16e3 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -33,7 +33,6 @@
   exiftool,
   mimalloc,
   openexr,
-  ilmbase,
   opencolorio,
   color-transformation-language,
 }:
@@ -92,7 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     libcanberra-gtk3
     mimalloc
     openexr
-    ilmbase
     opencolorio
     color-transformation-language
   ];
