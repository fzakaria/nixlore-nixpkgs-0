From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] libdex: 1.2.0 -> 1.2.1
Date: Thu, 10 Dec 2026 21:53:14 +0000
Message-ID: <600515.patch.8ed2bc941d9a@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/8ed2bc941d9a0e29afe6a98767e4113d37b99ce5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215314.p5NsLcCn4Fb3buoWzwSzu4ZpuW4PSfsuq111IFo18Mc@z>

https://gitlab.gnome.org/GNOME/libdex/-/compare/1.2.0...1.2.1
---
 pkgs/by-name/li/libdex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdex/package.nix b/pkgs/by-name/li/libdex/package.nix
index 85d0f66a8c6a..b34b09f71ae1 100644
--- a/pkgs/by-name/li/libdex/package.nix
+++ b/pkgs/by-name/li/libdex/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdex";
-  version = "1.2.0";
+  version = "1.2.1";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libdex/${lib.versions.majorMinor finalAttrs.version}/libdex-${finalAttrs.version}.tar.xz";
-    hash = "sha256-afWyRMIfZAKDHDq4r4WgF3L3L7EYZ3OIQ28S8yv7Btk=";
+    hash = "sha256-BAl0cdQ/pybeORdPVQpKBUcMWwY0A6hKb7QyOJhsum8=";
   };
 
   nativeBuildInputs = [
