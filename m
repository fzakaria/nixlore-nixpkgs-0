From: "Philip Hofstetter" <phofstetter@sensational.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackfire: 2.29.7 -> 2.30.1
Date: Wed, 28 Jan 2026 09:35:55 +0000
Message-ID: <484669.patch.f8f5a5444b9f@nixpkgs.nixlore.dev>
In-Reply-To: <484669@nixpkgs.nixlore.dev>
References: <484669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484669/commits/f8f5a5444b9fc5e02bd095067df558ebe0c879d2
X-GitHub-Login: pilif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackfire/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bl/blackfire/package.nix b/pkgs/by-name/bl/blackfire/package.nix
index d90289827fa2..6162d3702044 100644
--- a/pkgs/by-name/bl/blackfire/package.nix
+++ b/pkgs/by-name/bl/blackfire/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "blackfire";
-  version = "2.29.7";
+  version = "2.30.1";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -60,23 +60,23 @@ stdenv.mkDerivation rec {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_amd64.deb";
-        sha256 = "47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=";
+        sha256 = "WEBRK+tk3MjOUUlB9oOs6t0KZzK2VQyGju+S6EZvafk=";
       };
       "i686-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_i386.deb";
-        sha256 = "47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=";
+        sha256 = "ja/8RpyGzNU+Jsn3mlUd7zgQvL41T1YMYdehUMAierw=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://packages.blackfire.io/debian/pool/any/main/b/blackfire/blackfire_${version}_arm64.deb";
-        sha256 = "47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=";
+        sha256 = "drK+G9Bydgq10UJUtwBBCmsHOrYvJUsSMgEwET4LZTs=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://packages.blackfire.io/blackfire/${version}/blackfire-darwin_arm64.pkg.tar.gz";
-        sha256 = "TvxIm4plE7nnTIkJNfCzxzr2r0B2Aqlxdveb1M+sqL4=";
+        sha256 = "DWz+OmUZx5dDXLYjpby+GhXtZFe4lTiN4hbi5Hk+OnU=";
       };
       "x86_64-darwin" = fetchurl {
         url = "https://packages.blackfire.io/blackfire/${version}/blackfire-darwin_amd64.pkg.tar.gz";
-        sha256 = "oNDNIPBqvaARz9W967bxuvo2bpPORiHci3sryGqznsU=";
+        sha256 = "TJ/uAGC1Cr1CYHZM/qUcdTmbvI9A7z22ixPlDCHvm+g=";
       };
     };
 
