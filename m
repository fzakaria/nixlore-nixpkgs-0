From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetype: 2.13.3 -> 2.14.1
Date: Tue, 16 Sep 2025 00:05:43 +0000
Message-ID: <443291.patch.bbfc1c57072e@nixpkgs.nixlore.dev>
In-Reply-To: <443291@nixpkgs.nixlore.dev>
References: <443291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443291/commits/bbfc1c57072e8d94f120fe13b8e4f4bc357d46ab
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceforge.net/projects/freetype/files/freetype2/2.14.1
Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/fr/freetype/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 2ffbca5c44f6..2e442c34ca41 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -12,7 +12,6 @@
   brotli,
   libpng,
   gnumake,
-  glib,
 
   # FreeType supports LCD filtering (colloquially referred to as sub-pixel rendering).
   # LCD filtering is also known as ClearType and covered by several Microsoft patents.
@@ -39,7 +38,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freetype";
-  version = "2.13.3";
+  version = "2.14.1";
 
   src =
     let
@@ -47,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     fetchurl {
       url = "mirror://savannah/${pname}/${pname}-${version}.tar.xz";
-      sha256 = "sha256-BVA1BmbUJ8dNrrhdWse7NTrLpfdpVjlZlTEanG8GMok=";
+      sha256 = "sha256-MkJ+jEcawJWFMhKjeu+BbGC0IFLU2eSCMLqzvfKTbMw=";
     };
 
   propagatedBuildInputs = [
