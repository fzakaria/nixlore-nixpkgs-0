From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] courier-unicode: 2.3.2 -> 2.4.0
Date: Sun, 26 Oct 2025 18:01:00 +0000
Message-ID: <455953.patch.82115da3eff2@nixpkgs.nixlore.dev>
In-Reply-To: <455953@nixpkgs.nixlore.dev>
References: <455953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455953/commits/82115da3eff2232edc52190318854c443264097b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
```
2.4.0

2025-08-24  Sam Varshavchik  <mrsam@courier-mta.com>

	* Updated to the Unicode 16 standard.

2025-08-10  Sam Varshavchik  <mrsam@courier-mta.com>

	* unicode.c: when a conversion error is encountered try to include
	the unconverted input in the output, as <##> sequences.

2025-08-07  Sam Varshavchik  <mrsam@courier-mta.com>

	* unicodecpp.C (unicode::iconvert::convert): Fix null ptr
	dereference.

2025-05-25  Sam Varshavchik  <mrsam@courier-mta.com>

	* Use C++17 features for templates.

2025-05-11  Sam Varshavchik  <mrsam@courier-mta.com>

	* ABI break. Update the C++ API to C++17. Several functions'
	std::u32string parameter replaced with a std::u32string_view,
	where possible. Fill in a small functional gap, implement
	unicode::totitle().
```
---
 pkgs/by-name/co/courier-unicode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/courier-unicode/package.nix b/pkgs/by-name/co/courier-unicode/package.nix
index e8c757e1a395..c62ac7747720 100644
--- a/pkgs/by-name/co/courier-unicode/package.nix
+++ b/pkgs/by-name/co/courier-unicode/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "courier-unicode";
-  version = "2.3.2";
+  version = "2.4.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/courier/courier-unicode/${version}/courier-unicode-${version}.tar.bz2";
-    sha256 = "sha256-tkXS8AqrvGgjIO3mlspQIBJm9xChvOxKxQQmlcmef2k=";
+    hash = "sha256-6Ay88OOmzC56Z+waGDDWxOiqD/aXcy7B0R5UTg5kVw8=";
   };
 
   nativeBuildInputs = [
