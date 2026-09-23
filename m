From: =?utf-8?q?Ak=E1=B9=A3aya_=C5=9Ar=C4=ABniv=C4=81san?= <akssri@vakra.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttf-indic: use mirror URL for source (#565384)
Date: Wed, 23 Sep 2026 04:31:11 +0000
Message-ID: <566077.patch.943c702f880a@nixpkgs.nixlore.dev>
In-Reply-To: <566077@nixpkgs.nixlore.dev>
References: <566077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566077/commits/943c702f880a5b85bbd22112fbb7a0549eb1545f
X-GitHub-Login: akssri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-indic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttf-indic/package.nix b/pkgs/by-name/tt/ttf-indic/package.nix
index 52c980660c89..0e2b5c04c5bb 100644
--- a/pkgs/by-name/tt/ttf-indic/package.nix
+++ b/pkgs/by-name/tt/ttf-indic/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "0.2";
 
   src = fetchurl {
-    url = "https://www.indlinux.org/downloads/files/indic-otf-${version}.tar.gz";
+    url = "https://laban.lysator.liu.se/pub/void-ppc-sources/indic-otf-${version}/indic-otf-${version}.tar.gz";
     hash = "sha256-ZFmg1JanAf3eeF7M+yohrXYSUb0zLgNSFldEMzkhXnI=";
   };
 
