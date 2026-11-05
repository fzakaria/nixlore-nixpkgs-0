From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmikmod: 3.3.13 -> 3.3.16
Date: Thu, 05 Nov 2026 15:15:33 +0000
Message-ID: <583657.patch.358192abb65d@nixpkgs.nixlore.dev>
In-Reply-To: <583657@nixpkgs.nixlore.dev>
References: <583657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583657/commits/358192abb65dc91f4b60998da6d3f416a210f2d2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-111165 [1] and CVE-2026-111166 [2]
Closes #562325

[1] https://sourceforge.net/p/mikmod/mikmod/ci/8f814ebfc0ca66f6471b1f448ff8b904e7d56a53/
[2] https://sourceforge.net/p/mikmod/mikmod/ci/b5f742e4e995d7503efee695ef26f275bba4c938/
---
 pkgs/by-name/li/libmikmod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index eed21156d237..83c8745efeea 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmikmod";
-  version = "3.3.13";
+  version = "3.3.16";
 
   src = fetchurl {
     url = "mirror://sourceforge/mikmod/libmikmod-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-n8F5n36mqVx8WILemL6F/H0gugpKb8rK4RyMazgrsgc=";
+    sha256 = "sha256-eyTkFGiw3+f64RBK5qDXxS4Epl4YUbJoxwdOTQZoWlM=";
   };
 
   buildInputs = [ texinfo ] ++ optional stdenv.hostPlatform.isLinux alsa-lib;
