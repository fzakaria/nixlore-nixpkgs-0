From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atkmm_2_36: 2.36.3 -> 2.36.4
Date: Tue, 26 May 2026 22:40:19 +0000
Message-ID: <524619.patch.84232092eeaa@nixpkgs.nixlore.dev>
In-Reply-To: <524619@nixpkgs.nixlore.dev>
References: <524619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524619/commits/84232092eeaa41b559fbf5c631a853d0952cd093
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkmm_2_36/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atkmm_2_36/package.nix b/pkgs/by-name/at/atkmm_2_36/package.nix
index c86abd5b2abc..0aead85a6014 100644
--- a/pkgs/by-name/at/atkmm_2_36/package.nix
+++ b/pkgs/by-name/at/atkmm_2_36/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atkmm";
-  version = "2.36.3";
+  version = "2.36.4";
 
   src = fetchurl {
     url = "mirror://gnome/sources/atkmm/${lib.versions.majorMinor finalAttrs.version}/atkmm-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-bsJk6qDE3grbcgLGABcL3pp/vk1Ga/vpQOr3+qpsWXQ=";
+    sha256 = "sha256-Gc0HWO11LLifW/AiR2Y9+tCSbZNRmEog48bPfaYlUqw=";
   };
 
   outputs = [
