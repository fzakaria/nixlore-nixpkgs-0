From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/93] comic-neue: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:58 +0000
Message-ID: <516961.patch.ff8c436dd93f@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/ff8c436dd93f11eabc2d88c43e4a88bb51523b24
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comic-neue/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/comic-neue/package.nix b/pkgs/by-name/co/comic-neue/package.nix
index 659b5197c0cc..d5f95fe7f7cf 100644
--- a/pkgs/by-name/co/comic-neue/package.nix
+++ b/pkgs/by-name/co/comic-neue/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -pv $out/share/{doc/${pname}-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
+    mkdir -pv $out/share/{doc/comic-neue-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
     cp -v {FONTLOG,OFL-FAQ,OFL}.txt $out/share/doc/
     cp -v Booklet-ComicNeue.pdf $out/share/doc/
     cp -v Fonts/OTF/ComicNeue-Angular/*.otf $out/share/fonts/opentype
