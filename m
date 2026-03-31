From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] color-transformation-language: drop unused ilmbase dependency
Date: Tue, 31 Mar 2026 19:00:30 +0000
Message-ID: <505423.patch.82c198935670@nixpkgs.nixlore.dev>
In-Reply-To: <505423@nixpkgs.nixlore.dev>
References: <505423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505423/commits/82c198935670413787d11f130091ef514327f8ab
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses OpenEXR 3, which doesn't need it.

(cherry picked from commit f3a756f86b5d2d2a1c1e64ad3d9d185712274606)
---
 pkgs/by-name/co/color-transformation-language/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/color-transformation-language/package.nix b/pkgs/by-name/co/color-transformation-language/package.nix
index 1fd5403142c9..24e1651244b9 100644
--- a/pkgs/by-name/co/color-transformation-language/package.nix
+++ b/pkgs/by-name/co/color-transformation-language/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  ilmbase,
   openexr,
   libtiff,
   aces-container,
@@ -22,7 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    ilmbase
     openexr
     libtiff
     aces-container
