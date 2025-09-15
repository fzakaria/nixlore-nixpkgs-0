From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus_font: correct license
Date: Mon, 15 Sep 2025 04:20:43 +0000
Message-ID: <443057.patch.496c052f3a84@nixpkgs.nixlore.dev>
In-Reply-To: <443057@nixpkgs.nixlore.dev>
References: <443057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443057/commits/496c052f3a84cdbc2118f7d5d834a7ebceb71c2b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminus_font/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminus_font/package.nix b/pkgs/by-name/te/terminus_font/package.nix
index 7236c493bbcf..05a7ff355f3d 100644
--- a/pkgs/by-name/te/terminus_font/package.nix
+++ b/pkgs/by-name/te/terminus_font/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
       EGA/VGA-bold for 8x14 and 8x16.
     '';
     homepage = "https://terminus-font.sourceforge.net/";
-    license = licenses.gpl2Plus;
+    license = licenses.ofl;
   };
 }
