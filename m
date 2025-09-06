From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_060/100]_yelp-xsl:_42.4_=E2=86=92_49.beta?=
Date: Sat, 06 Sep 2025 17:35:24 +0000
Message-ID: <440720.patch.7326976b4478@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/7326976b447875ae66960a36c39a8d9d2656655b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/yelp-xsl/-/compare/42.4...49.beta

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/ye/yelp-xsl/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ye/yelp-xsl/package.nix b/pkgs/by-name/ye/yelp-xsl/package.nix
index 4004318a7ce1..9f5698e88bd0 100644
--- a/pkgs/by-name/ye/yelp-xsl/package.nix
+++ b/pkgs/by-name/ye/yelp-xsl/package.nix
@@ -7,18 +7,17 @@
   fetchurl,
   pkg-config,
   itstool,
-  libxml2,
   libxslt,
   gnome,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yelp-xsl";
-  version = "42.4";
+  version = "49.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/yelp-xsl/${lib.versions.major finalAttrs.version}/yelp-xsl-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/euwfrLman+3oNzmrYJIrSmku7E0uoKRKMoQT1ir19E=";
+    hash = "sha256-yhvk5jrMXx15oVFCeHn7DAALLKHTJygU4LJPe8B9mT0=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     gettext
     itstool
-    libxml2
     libxslt
   ];
 
