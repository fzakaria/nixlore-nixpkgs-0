From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] epiphany: 51.2 -> 51.3
Date: Thu, 10 Dec 2026 21:53:03 +0000
Message-ID: <600515.patch.87a810380937@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/87a8103809376af4fed7971fe0f8e864188d054a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215303.zXl9_YabXtaeZ-oY0AJtEgS37p5OJm7HvZYiyOnv-Gs@z>

https://gitlab.gnome.org/GNOME/epiphany/-/compare/51.2...51.3
---
 pkgs/by-name/ep/epiphany/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 4961bce40968..a8f2b3081660 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -40,11 +40,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "51.2";
+  version = "51.3";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-5F2TSD1ivusms2s5/i+MtVEf/m3czH/t/1Wx48wKXDA=";
+    hash = "sha256-i49GA/BRwMvruj85TlQQ0skBH4DJzaFW2kDYAp4DCWQ=";
   };
 
   nativeBuildInputs = [
