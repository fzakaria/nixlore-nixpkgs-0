From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbear: 2025.88 -> 2025.89
Date: Wed, 17 Dec 2025 15:40:28 +0000
Message-ID: <471701.patch.ff2465c93398@nixpkgs.nixlore.dev>
In-Reply-To: <471701@nixpkgs.nixlore.dev>
References: <471701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471701/commits/ff2465c93398161d370771ecacbb00b92e799b8d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mkj/dropbear/raw/DROPBEAR_2025.89/CHANGES

Fixes: CVE-2025-14282, CVE-2019-6111
---
 pkgs/by-name/dr/dropbear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index edd8f75f7367..a6001c904174 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -20,11 +20,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "dropbear";
-  version = "2025.88";
+  version = "2025.89";
 
   src = fetchurl {
     url = "https://matt.ucc.asn.au/dropbear/releases/dropbear-${version}.tar.bz2";
-    sha256 = "sha256-eD9Q6iexfBbaiVePr9tt7PpEu49lkOVpik5NNnLcU9Q=";
+    sha256 = "sha256-DR98pxHPwzbcioXmcsq5z9giOgL+LaCkp661jJ4RNjQ=";
   };
 
   CFLAGS = lib.pipe (lib.attrNames dflags) [
