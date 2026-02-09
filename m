From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] libxmu: 1.3.0 -> 1.3.1
Date: Mon, 09 Feb 2026 21:54:23 +0000
Message-ID: <488875.patch.2e550f082d72@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/2e550f082d72afefdf2fdea93a961fe863d44179
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes compilation for 32-bit targets:
https://gitlab.freedesktop.org/xorg/lib/libxmu/-/commit/3d207f8600adbc8fad6f5a5daaa66bf3961d9bdd
---
 pkgs/by-name/li/libxmu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxmu/package.nix b/pkgs/by-name/li/libxmu/package.nix
index 85443e33af8f..ca531f255210 100644
--- a/pkgs/by-name/li/libxmu/package.nix
+++ b/pkgs/by-name/li/libxmu/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxmu";
-  version = "1.3.0";
+  version = "1.3.1";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXmu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mDsJCiRaM/LqVhiVv4rtW3Ce8lrAavDhzP/s8VrMCdU=";
+    hash = "sha256-gamelMRQHoHEJ8uqShF0i1hJM+lLehVoMMNiElaFe8Q=";
   };
 
   strictDeps = true;
