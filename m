From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] quattrocento-sans: remove homepage
Date: Fri, 25 Sep 2026 22:34:19 +0000
Message-ID: <566993.patch.23501ecfb7a1@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/23501ecfb7a1d497705dbee8ab6233e70d7ed379
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quattrocento-sans/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qu/quattrocento-sans/package.nix b/pkgs/by-name/qu/quattrocento-sans/package.nix
index 41fe9a6964c9..06ddefcfcf45 100644
--- a/pkgs/by-name/qu/quattrocento-sans/package.nix
+++ b/pkgs/by-name/qu/quattrocento-sans/package.nix
@@ -24,7 +24,6 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "http://www.impallari.com/quattrocentosans/";
     description = "Classic, elegant and sober sans-serif typeface";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
