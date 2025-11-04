From: "Gwendal Beaumont" <gwendal.beaumont@imt-atlantique.fr>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_papers:_48.5_=E2=86=92_49.1?=
Date: Tue, 04 Nov 2025 14:49:40 +0000
Message-ID: <458493.patch.8ad74d3e7c14@nixpkgs.nixlore.dev>
In-Reply-To: <458493@nixpkgs.nixlore.dev>
References: <458493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458493/commits/8ad74d3e7c14893fac4c57dd164f13a9c31f3d6b
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/papers/-/compare/48.5...49.1
---
 pkgs/by-name/pa/papers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index c3dbc70c1983..c963ce6f6157 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -37,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "papers";
-  version = "48.5";
+  version = "49.1";
 
   outputs = [
     "out"
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/papers/${lib.versions.major finalAttrs.version}/papers-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DMjXLHHT2KqxvhCuGUGkzZLNHip+gwq3aA4sgt+xnAs=";
+    hash = "sha256-SrI6Z4l73da+LWKYIQ//YCz+wPNWiLxb/ycDYLB4TCk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       pname
       version
       ;
-    hash = "sha256-1HFecOTn84m9lT166HlmYjqP+KN/ZOTWW4ztigrpqNQ=";
+    hash = "sha256-Pjhpo44Zau2z6aWEQEcIPy3aUYplwdF/XIkO/1Zl+kg=";
   };
 
   nativeBuildInputs = [
