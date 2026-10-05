From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mph-2b-damase: fix license
Date: Mon, 05 Oct 2026 19:54:18 +0000
Message-ID: <570604.patch.e8d141dc261b@nixpkgs.nixlore.dev>
In-Reply-To: <570604@nixpkgs.nixlore.dev>
References: <570604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570604/commits/e8d141dc261bf20736a1b7af911c4be533528000
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorrectly marked unfree in #562147; the font file itself
embeds this license data.
---
 pkgs/by-name/mp/mph_2b_damase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mph_2b_damase/package.nix b/pkgs/by-name/mp/mph_2b_damase/package.nix
index 66211ab719da..fdcbb36906d0 100644
--- a/pkgs/by-name/mp/mph_2b_damase/package.nix
+++ b/pkgs/by-name/mp/mph_2b_damase/package.nix
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    # Some other repositories list it as Public Domain; couldn't find evidence for this
-    license = lib.licenses.unfree;
+    # Font file has metadata listing it as PD
+    license = lib.licenses.publicDomain;
     homepage = "https://www.wazu.jp/gallery/views/View_MPH2BDamase.html";
   };
 }
