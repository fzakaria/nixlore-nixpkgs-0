From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: 3.4.0 -> 3.5.0
Date: Sat, 12 Sep 2026 19:35:44 +0000
Message-ID: <562675.patch.fe7b11d08e21@nixpkgs.nixlore.dev>
In-Reply-To: <562675@nixpkgs.nixlore.dev>
References: <562675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562675/commits/fe7b11d08e21618be34f23776fa173af6eb8d2f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index d4762b5a66e0..02513a55fdfb 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -26,12 +26,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "3.4.0";
-  revision = "73";
+  version = "3.5.0";
+  revision = "75";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha512-1VDbejiLW8HrvZ/2aoUpphVIuq8g/2+gvdZ0gPaO5vxDStwarJAcobyQ/xVXySZDzoyFQ974aQBV7M0c1AuXng==";
+    hash = "sha512-7mxxam+Fqbyi9VY3MHqY3bllYkMm8OF5+ifOqVLp/F/uSfSJ6XURTtmnqKIR8flXclRPi9yci6BCmk5NXWMglw==";
   };
 
   nativeBuildInputs = [
