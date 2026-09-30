From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibmm_2_4: 2.66.8 -> 2.66.10
Date: Wed, 30 Sep 2026 12:31:51 +0000
Message-ID: <568645.patch.87b7345feeb5@nixpkgs.nixlore.dev>
In-Reply-To: <568645@nixpkgs.nixlore.dev>
References: <568645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568645/commits/87b7345feeb5fbf507366c50ad8bffb251d21e8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glibmm_2_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
index 1bcc205b000b..9801de790a8c 100644
--- a/pkgs/by-name/gl/glibmm_2_4/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_4/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glibmm";
-  version = "2.66.8";
+  version = "2.66.10";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
+    hash = "sha256-K2F4AgOu2Y5wHT6lfI81PnyK2pcGp5vngvbFFT3QNcA=";
   };
 
   outputs = [
