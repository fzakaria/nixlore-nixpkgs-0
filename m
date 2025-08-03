From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trillian-im: remove unused webkitgtk_4_0 dependency
Date: Sun, 03 Aug 2025 16:47:18 +0000
Message-ID: <430693.patch.abad83c495c1@nixpkgs.nixlore.dev>
In-Reply-To: <430693@nixpkgs.nixlore.dev>
References: <430693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430693/commits/abad83c495c1ce10f694b61d0f02b8d17741a909
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trillian-im/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/tr/trillian-im/package.nix b/pkgs/by-name/tr/trillian-im/package.nix
index 1f89d57294d8..883c38ebf239 100644
--- a/pkgs/by-name/tr/trillian-im/package.nix
+++ b/pkgs/by-name/tr/trillian-im/package.nix
@@ -17,7 +17,6 @@
   librsvg,
   libzip,
   openssl,
-  webkitgtk_4_0,
   libappindicator-gtk3,
 }:
 
@@ -49,7 +48,6 @@ stdenv.mkDerivation rec {
     librsvg
     libzip
     openssl
-    webkitgtk_4_0
     libappindicator-gtk3
   ];
 
