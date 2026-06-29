From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibmm: 2.66.8 -> 2.66.10
Date: Mon, 29 Jun 2026 16:58:50 +0000
Message-ID: <536727.patch.b9a8f670410d@nixpkgs.nixlore.dev>
In-Reply-To: <536727@nixpkgs.nixlore.dev>
References: <536727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536727/commits/b9a8f670410d5056a25c40ca86eada211dca28b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glibmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glibmm/package.nix b/pkgs/by-name/gl/glibmm/package.nix
index d5c50259eddb..e9b9bc0ec469 100644
--- a/pkgs/by-name/gl/glibmm/package.nix
+++ b/pkgs/by-name/gl/glibmm/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glibmm";
-  version = "2.66.8";
+  version = "2.66.10";
 
   src = fetchurl {
     url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
+    hash = "sha256-K2F4AgOu2Y5wHT6lfI81PnyK2pcGp5vngvbFFT3QNcA=";
   };
 
   outputs = [
