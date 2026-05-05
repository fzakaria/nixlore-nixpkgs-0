From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/93] cups-drv-rastertosag-gdi: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:07 +0000
Message-ID: <516961.patch.c7422d4cde4c@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/c7422d4cde4ced7198947371456c0ee88fd0a0b3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix b/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix
index c7a0130f3925..4d4f96c1f2c5 100644
--- a/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix
+++ b/pkgs/by-name/cu/cups-drv-rastertosag-gdi/package.nix
@@ -11,13 +11,13 @@ python3Packages.buildPythonApplication rec {
   pname = "rastertosag-gdi";
   version = "0.1";
   src = fetchzip {
-    url = "https://www.openprinting.org/download/printing/${pname}/${pname}-${version}.tar.gz";
+    url = "https://www.openprinting.org/download/printing/rastertosag-gdi/rastertosag-gdi-${version}.tar.gz";
     sha256 = "1ldplpv497j8vhw24sksg3fiw8c5pqr0wajajh7p5xpvb6zlcmvw";
   };
   patches = [
     # port to python 3
     (fetchpatch {
-      url = "https://sources.debian.org/data/main/r/${pname}/0.1-7/debian/patches/0001-${pname}-python3.patch";
+      url = "https://sources.debian.org/data/main/r/rastertosag-gdi/0.1-7/debian/patches/0001-rastertosag-gdi-python3.patch";
       sha256 = "1l3xbrs67025595k9ba5794q3s74anizpbxwsshcfhmbrzd9h8hg";
     })
   ];
