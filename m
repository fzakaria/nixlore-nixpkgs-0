From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ansifilter: adopt
Date: Wed, 03 Dec 2025 09:50:00 +0000
Message-ID: <467425.patch.c05be33f5a92@nixpkgs.nixlore.dev>
In-Reply-To: <467425@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425/commits/c05be33f5a920be815725d939b76fa3547ab2ce3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 29dcdd7026cd..8e35f25764dd 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://www.andre-simon.de/doku/ansifilter/en/ansifilter.html";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ doronbehar ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
