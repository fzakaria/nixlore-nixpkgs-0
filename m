From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librsvg: 2.63.0 -> 2.63.4
Date: Fri, 06 Nov 2026 16:40:02 +0000
Message-ID: <584084.patch.6a4cf60b3b6f@nixpkgs.nixlore.dev>
In-Reply-To: <584084@nixpkgs.nixlore.dev>
References: <584084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584084/commits/6a4cf60b3b6f8dadbace27d260101f830e91b9ee
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/librsvg/-/compare/2.63.0...2.63.4
---
 pkgs/by-name/li/librsvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 57f0dd709127..74d373b0b705 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -50,7 +50,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librsvg";
-  version = "2.63.0";
+  version = "2.63.4";
 
   outputs = [
     "out"
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/librsvg/${lib.versions.majorMinor finalAttrs.version}/librsvg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-yrf30TJvsAHk6583mQ3mbUV4pfSEZVB0caaTItizJuM=";
+    hash = "sha256-MfB9k1Da0/iWT9YTwxMJrBYP3vE9+sWd9v0ILeeNbo8=";
   };
 
   # FIXME: This patch should be made unconditional the next time librsvg is
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "librsvg-deps-${finalAttrs.version}";
-    hash = "sha256-QJjP4VpIl/0vXjvsOQCkh+0zsKanEva9A1YlkGi3BL4=";
+    hash = "sha256-HXNpilwfKx+IYgZRIunKY8vSP9DgQKIn0zkBvjLR46o=";
     dontConfigure = true;
   };
 
