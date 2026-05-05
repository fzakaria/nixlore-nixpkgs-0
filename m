From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubik: set license
Date: Tue, 05 May 2026 19:12:28 +0000
Message-ID: <516982.patch.0bedef69d947@nixpkgs.nixlore.dev>
In-Reply-To: <516982@nixpkgs.nixlore.dev>
References: <516982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516982/commits/0bedef69d94798619f3246aad0f29889a3b9d785
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://fonts.google.com/specimen/Rubik/license
---
 pkgs/by-name/ru/rubik/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/rubik/package.nix b/pkgs/by-name/ru/rubik/package.nix
index 67ac23964f55..2cfa62c3b8d5 100644
--- a/pkgs/by-name/ru/rubik/package.nix
+++ b/pkgs/by-name/ru/rubik/package.nix
@@ -46,5 +46,6 @@ stdenvNoCC.mkDerivation {
       glyphs were improved, and glyph set was expanded to GF Cyrillic Plus.
     '';
     platforms = lib.platforms.all;
+    license = lib.licenses.ofl;
   };
 }
