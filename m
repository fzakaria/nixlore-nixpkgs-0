From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt: remove unused gnutls, libgcrypt, libgpg-error
Date: Wed, 16 Sep 2026 12:53:13 +0000
Message-ID: <563886.patch.d2547f489061@nixpkgs.nixlore.dev>
In-Reply-To: <563886@nixpkgs.nixlore.dev>
References: <563886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563886/commits/d2547f4890612826fbc621ef2c5321df17da4032
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/ap/apt/package.nix b/pkgs/by-name/ap/apt/package.nix
index 01704214f43c..f2bfa0382a6b 100644
--- a/pkgs/by-name/ap/apt/package.nix
+++ b/pkgs/by-name/ap/apt/package.nix
@@ -11,10 +11,7 @@
   doxygen,
   dpkg,
   gettext,
-  gnutls,
   gtest,
-  libgcrypt,
-  libgpg-error,
   libseccomp,
   libtasn1,
   libxslt,
@@ -75,10 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     db
     dpkg
-    gnutls
     gtest
-    libgcrypt
-    libgpg-error
     libseccomp
     libtasn1
     lz4
@@ -96,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeOptionType "filepath" "BERKELEY_INCLUDE_DIRS" "${lib.getDev db}/include")
     (lib.cmakeOptionType "filepath" "DPKG_DATADIR" "${dpkg}/share/dpkg")
     (lib.cmakeOptionType "filepath" "DOCBOOK_XSL" "${docbook_xsl}/share/xml/docbook-xsl")
-    (lib.cmakeOptionType "filepath" "GNUTLS_INCLUDE_DIR" "${lib.getDev gnutls}/include")
     (lib.cmakeFeature "DROOT_GROUP" "root")
     (lib.cmakeBool "USE_NLS" withNLS)
     (lib.cmakeBool "WITH_DOC" withDocs)
