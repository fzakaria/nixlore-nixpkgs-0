From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttf_bitstream_vera: use `lib.licenses.bitstreamVera`
Date: Mon, 28 Sep 2026 20:35:48 +0000
Message-ID: <568013.patch.859fb687f888@nixpkgs.nixlore.dev>
In-Reply-To: <568013@nixpkgs.nixlore.dev>
References: <568013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568013/commits/859fb687f888fa77d1486eaf703bf9505d68ab2a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf_bitstream_vera/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix b/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
index cddd1edfca17..081251d26201 100644
--- a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
+++ b/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
@@ -21,10 +21,5 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta.license = {
-    shortName = "bitstream-vera";
-    fullName = "Bitstream Vera Fonts Copyright";
-    free = false; # Cannot be sold by itself
-    redistributable = true;
-  };
+  meta.license = lib.licenses.bitstreamVera;
 }
