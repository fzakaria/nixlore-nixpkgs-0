From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] kochi-substitute: remove homepage
Date: Fri, 25 Sep 2026 21:51:14 +0000
Message-ID: <566973.patch.11921ee0d677@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/11921ee0d677aa48ece88d8b15d7ee255adc01c7
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kochi-substitute/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
index 875b5ca1453a..dcf2d22e3e6e 100644
--- a/pkgs/by-name/ko/kochi-substitute/package.nix
+++ b/pkgs/by-name/ko/kochi-substitute/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation {
       versions of the fonts, which remove some non-free glyphs that were added
       from the naga10 font.
     '';
-    homepage = "https://osdn.net/projects/efont/";
     license = lib.licenses.wadalab;
     maintainers = [ lib.maintainers.auntie ];
   };
