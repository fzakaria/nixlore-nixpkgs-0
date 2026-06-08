From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xosview2: 2.3.4 -> 2.3.5
Date: Mon, 08 Jun 2026 00:53:09 +0000
Message-ID: <529340.patch.5c3ecc29ed6c@nixpkgs.nixlore.dev>
In-Reply-To: <529340@nixpkgs.nixlore.dev>
References: <529340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529340/commits/5c3ecc29ed6c3b241c255f1b819b0d76ac4369a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosview2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xosview2/package.nix b/pkgs/by-name/xo/xosview2/package.nix
index 3fba23da1fb1..f4db33646c99 100644
--- a/pkgs/by-name/xo/xosview2/package.nix
+++ b/pkgs/by-name/xo/xosview2/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xosview2";
-  version = "2.3.4";
+  version = "2.3.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/xosview/xosview2-${finalAttrs.version}.tar.gz";
-    hash = "sha256-tNBZdhCy8jpbTA19T8hxCO2c+wxy03EJ9ar3GAjOpcU=";
+    hash = "sha256-aQugI9rL0N1qLxUrUvwP7Gk2z3v+PC/+BNVlINqvT8g=";
   };
 
   outputs = [
