From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/51] viking: pin nettle_3
Date: Mon, 07 Dec 2026 22:58:13 +0000
Message-ID: <598990.patch.a81164ab88bb@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/a81164ab88bbf274b92751ddc6176a875107f3e7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viking/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/viking/package.nix b/pkgs/by-name/vi/viking/package.nix
index fc726f7b40ae..60d4c4a7b42e 100644
--- a/pkgs/by-name/vi/viking/package.nix
+++ b/pkgs/by-name/vi/viking/package.nix
@@ -30,7 +30,7 @@
   withMBTiles ? true,
   sqlite,
   withMd5Hash ? true,
-  nettle,
+  nettle_3,
   withOAuth ? true,
   liboauth,
   withRealtimeGPSTracking ? (!stdenv.hostPlatform.isDarwin),
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withMagic file
   ++ lib.optional withMapnik mapnik
   ++ lib.optional withMBTiles sqlite
-  ++ lib.optional withMd5Hash nettle
+  ++ lib.optional withMd5Hash nettle_3
   ++ lib.optional withOAuth liboauth
   ++ lib.optional withRealtimeGPSTracking gpsd;
 
