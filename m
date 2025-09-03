From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/53] mpage: switch license to gpl2Plus
Date: Wed, 03 Sep 2025 21:24:16 +0000
Message-ID: <439982.patch.55406d35ab5a@nixpkgs.nixlore.dev>
In-Reply-To: <439982@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982/commits/55406d35ab5aaad0318be38746fade54a9bcefe0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpage/package.nix b/pkgs/by-name/mp/mpage/package.nix
index ef6cfa8e381d..3f247a65a37a 100644
--- a/pkgs/by-name/mp/mpage/package.nix
+++ b/pkgs/by-name/mp/mpage/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
       ISO 8859.1 to print 8-bit characters.
     '';
 
-    license = "liberal"; # a non-copyleft license, see `Copyright' file
+    license = lib.licenses.gpl2Plus;
     homepage = "http://www.mesa.nl/pub/mpage/";
     platforms = lib.platforms.all;
   };
