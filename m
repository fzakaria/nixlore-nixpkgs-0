From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postscript-lexmark: add license
Date: Fri, 11 Sep 2026 03:11:20 +0000
Message-ID: <562105.patch.f35f72b6ff17@nixpkgs.nixlore.dev>
In-Reply-To: <562105@nixpkgs.nixlore.dev>
References: <562105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562105/commits/f35f72b6ff17890bb98a5e9583270a79af3aaaf6
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postscript-lexmark/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/postscript-lexmark/package.nix b/pkgs/by-name/po/postscript-lexmark/package.nix
index aafc3a786328..a99822924d0c 100644
--- a/pkgs/by-name/po/postscript-lexmark/package.nix
+++ b/pkgs/by-name/po/postscript-lexmark/package.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation {
     homepage = "https://www.openprinting.org/driver/Postscript-Lexmark/";
     description = "Lexmark Postscript Drivers";
     platforms = lib.platforms.linux;
+    license = lib.licenses.free; # Custom license that mostly pulls from BSD
   };
 }
