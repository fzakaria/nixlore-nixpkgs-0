From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: 3.3.0 -> 3.4.0
Date: Tue, 01 Sep 2026 18:20:44 +0000
Message-ID: <558878.patch.079d29e2dbc8@nixpkgs.nixlore.dev>
In-Reply-To: <558878@nixpkgs.nixlore.dev>
References: <558878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558878/commits/079d29e2dbc81a21c2572b9480e30ff1f0177bc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 7b5ad0582410..723776a88bf0 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -26,12 +26,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "3.3.0";
-  revision = "72";
+  version = "3.4.0";
+  revision = "73";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha512-Ah/+g/Pqd9HQfxjtKkZMtKoQ5u2IxmGPu6KqfSNCCW4ClQe5+l3QLAid8up436jPRwWlyeyIouANxUf02HRAug==";
+    hash = "sha512-1VDbejiLW8HrvZ/2aoUpphVIuq8g/2+gvdZ0gPaO5vxDStwarJAcobyQ/xVXySZDzoyFQ974aQBV7M0c1AuXng==";
   };
 
   nativeBuildInputs = [
