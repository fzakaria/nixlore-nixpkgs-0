From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zoom: do not use `NIX_CFLAGS_COMPILE`
Date: Thu, 21 May 2026 20:04:29 +0000
Message-ID: <522776.patch.78d513cbf044@nixpkgs.nixlore.dev>
In-Reply-To: <522776@nixpkgs.nixlore.dev>
References: <522776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522776/commits/78d513cbf0447be0a8fc6f9e119a32782c40b52f
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index a86bf60b077b..7e7d76e45871 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = "-I${freetype}/include/freetype2 -fgnu89-inline";
+  env.CFLAGS = "-fgnu89-inline";
 
   meta = {
     homepage = "https://www.logicalshift.co.uk/unix/zoom/";
