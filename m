From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] xbill: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 17:05:56 +0000
Message-ID: <492176.patch.9817b20b4c82@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176/commits/9817b20b4c82533fb3a56e56b6377624f83136cd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbill/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
index a8c1ba2c4aa2..20185d4007aa 100644
--- a/pkgs/by-name/xb/xbill/package.nix
+++ b/pkgs/by-name/xb/xbill/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     motif
   ];
 
-  NIX_CFLAGS_LINK = "-lXpm";
+  env.NIX_CFLAGS_LINK = "-lXpm";
 
   configureFlags = [
     "--with-x"
