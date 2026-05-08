From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_030/100]_totem-pl-parser:_3.26.6_=E2=86=92_3.26.7?=
Date: Fri, 08 May 2026 06:28:22 +0000
Message-ID: <517946.patch.28a743739b58@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946/commits/28a743739b5850a42de5099a99d0d72f034446a1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GNOME/totem-pl-parser/compare/V_3_26_6..3.26.7
---
 pkgs/by-name/to/totem-pl-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/totem-pl-parser/package.nix b/pkgs/by-name/to/totem-pl-parser/package.nix
index d2b93c95e5c6..beec96d34af0 100644
--- a/pkgs/by-name/to/totem-pl-parser/package.nix
+++ b/pkgs/by-name/to/totem-pl-parser/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "totem-pl-parser";
-  version = "3.26.6";
+  version = "3.26.7";
 
   src = fetchurl {
     url = "mirror://gnome/sources/totem-pl-parser/${lib.versions.majorMinor version}/totem-pl-parser-${version}.tar.xz";
-    sha256 = "wN8PaNXPnX2kPIHH8T8RFYNYNo+Ywi1Hci870EvTrBw=";
+    sha256 = "YNUXwayr5UrjN/ZEUSZPx2cwaW6q4mtUgPs3FmaJtfM=";
   };
 
   patches = [
