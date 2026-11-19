From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: 3.5.0 -> 3.5.1
Date: Thu, 19 Nov 2026 05:11:14 +0000
Message-ID: <590224.patch.e734ffdeef94@nixpkgs.nixlore.dev>
In-Reply-To: <590224@nixpkgs.nixlore.dev>
References: <590224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590224/commits/e734ffdeef943fcfe627ebb6ce1af54c0e525a4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 02513a55fdfb..ab79f1405ca5 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -26,12 +26,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "3.5.0";
-  revision = "75";
+  version = "3.5.1";
+  revision = "76";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha512-7mxxam+Fqbyi9VY3MHqY3bllYkMm8OF5+ifOqVLp/F/uSfSJ6XURTtmnqKIR8flXclRPi9yci6BCmk5NXWMglw==";
+    hash = "sha512-LSFLcUDuEpKm1mmRPKbuzf4ECJHZnfFnkSg/VT0DVJXMnfwOg74NJWU0H+Ez3GhZBwY5Aa4kCRn5iIrdNGB4Xg==";
   };
 
   nativeBuildInputs = [
