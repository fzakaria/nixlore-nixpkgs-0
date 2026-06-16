From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/17]_gupnp-av:_0.14.4_=E2=86=92_0.14.5?=
Date: Tue, 16 Jun 2026 18:21:59 +0000
Message-ID: <532400.patch.90cb46c1d3a1@nixpkgs.nixlore.dev>
In-Reply-To: <532400@nixpkgs.nixlore.dev>
References: <532400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532400/commits/90cb46c1d3a10295542eafc28ad0c2f5e35ee57a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gupnp-av/-/compare/gupnp-av-0.14.4...gupnp-av-0.14.5
(cherry picked from commit e20dab6b2ed0109bd9421019748187c63c7e749f)
---
 pkgs/by-name/gu/gupnp-av/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gupnp-av/package.nix b/pkgs/by-name/gu/gupnp-av/package.nix
index 9ab6982ea828..22422a67b388 100644
--- a/pkgs/by-name/gu/gupnp-av/package.nix
+++ b/pkgs/by-name/gu/gupnp-av/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gupnp-av";
-  version = "0.14.4";
+  version = "0.14.5";
 
   outputs = [
     "out"
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gupnp-av/${lib.versions.majorMinor finalAttrs.version}/gupnp-av-${finalAttrs.version}.tar.xz";
-    sha256 = "Idl0sydctdz1uKodmj/IDn7cpwaTX2+9AEx5eHE4+Mc=";
+    sha256 = "k5GPz1r1Kf2ls9LZ/Dt3zZPfiAZJObgvJJ9Vd9jeHAI=";
   };
 
   strictDeps = true;
