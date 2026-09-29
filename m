From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ttf-bitstream-vera: set more `meta` attributes
Date: Tue, 29 Sep 2026 09:36:25 +0000
Message-ID: <568192.patch.d3dc09734f31@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192/commits/d3dc09734f31ee3edfdf4ab6591a65359990eb7e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-bitstream-vera/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
index 36e438572359..22e566f0f7df 100644
--- a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
+++ b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
@@ -16,5 +16,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installFonts ];
 
-  meta.license = lib.licenses.bitstreamVera;
+  meta = {
+    description = "Typeface superfamily based on Bitstream Prima";
+    downloadPage = "https://download.gnome.org/sources/ttf-bitstream-vera/";
+    license = lib.licenses.bitstreamVera;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
 })
