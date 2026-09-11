From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttf-bitstream-vera: add license
Date: Fri, 11 Sep 2026 03:17:51 +0000
Message-ID: <562106.patch.d2d321864946@nixpkgs.nixlore.dev>
In-Reply-To: <562106@nixpkgs.nixlore.dev>
References: <562106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562106/commits/d2d321864946cb7cc7ee590db3bd13d9fb10c1b2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf_bitstream_vera/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix b/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
index 851cc9bf6b48..cddd1edfca17 100644
--- a/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
+++ b/pkgs/by-name/tt/ttf_bitstream_vera/package.nix
@@ -21,5 +21,10 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = { };
+  meta.license = {
+    shortName = "bitstream-vera";
+    fullName = "Bitstream Vera Fonts Copyright";
+    free = false; # Cannot be sold by itself
+    redistributable = true;
+  };
 }
