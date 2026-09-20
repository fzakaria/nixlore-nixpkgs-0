From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] bossa: fix homepage
Date: Sun, 20 Sep 2026 03:09:22 +0000
Message-ID: <565116.patch.c3357cf11ceb@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/c3357cf11ceb69a01cd1671cf0dcfb910a062b1a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bossa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bossa/package.nix b/pkgs/by-name/bo/bossa/package.nix
index 72b7f2a9a18b..edec7fea75ef 100644
--- a/pkgs/by-name/bo/bossa/package.nix
+++ b/pkgs/by-name/bo/bossa/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       Atmel's SAM-BA software. BOSSA is an acronym for Basic Open
       Source SAM-BA Application to reflect that goal.
     '';
-    homepage = "http://www.shumatech.com/web/products/bossa";
+    homepage = "https://github.com/shumatech/BOSSA";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
   };
