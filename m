From: "Gleb Smirnov" <glebsmirnov0708@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textpieces: 4.3.1 -> 4.3.2
Date: Sat, 03 Oct 2026 10:50:37 +0000
Message-ID: <569748.patch.47fa5458feeb@nixpkgs.nixlore.dev>
In-Reply-To: <569748@nixpkgs.nixlore.dev>
References: <569748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569748/commits/47fa5458feeba605cff08b9cf631ddcec7296172
X-GitHub-Login: liferooter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textpieces/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
index fe2d28ecb2ba..18b5d603cd99 100644
--- a/pkgs/by-name/te/textpieces/package.nix
+++ b/pkgs/by-name/te/textpieces/package.nix
@@ -20,18 +20,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "textpieces";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitLab {
     owner = "liferooter";
     repo = "textpieces";
     tag = finalAttrs.version;
-    hash = "sha256-BUhcPnvi6cuhaYYNZV9pvOLH/cIV3t7ncpG55fBjqwo=";
+    hash = "sha256-bMCa2n1szBe+tO8nZhmUrKNOshuV3csys0NVgW0nOGs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-bJKhakxHBhhqvgrFwEgaSNDI7cDaYQ+2SW/gSZzRvK0=";
+    hash = "sha256-hwF3nSGPBeHz52gaFVUFi1NDSi6nGRNuCwMi7KVRJWc=";
   };
 
   nativeBuildInputs = [
