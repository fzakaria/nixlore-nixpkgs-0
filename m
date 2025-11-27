From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/12]_quadrapassel:_49.1_=E2=86=92_49.2.1?=
Date: Thu, 27 Nov 2025 15:13:50 +0000
Message-ID: <465639.patch.193a0f4c624a@nixpkgs.nixlore.dev>
In-Reply-To: <465639@nixpkgs.nixlore.dev>
References: <465639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465639/commits/193a0f4c624a71fcad58708bd8f0fa5ca49be15e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/quadrapassel/-/compare/49.1...49.2.1

Changelog-Reviewed-By: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/qu/quadrapassel/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quadrapassel/package.nix b/pkgs/by-name/qu/quadrapassel/package.nix
index b88d2343b3b7..5fc8d7db93be 100644
--- a/pkgs/by-name/qu/quadrapassel/package.nix
+++ b/pkgs/by-name/qu/quadrapassel/package.nix
@@ -12,7 +12,6 @@
   librsvg,
   gsound,
   libmanette,
-  itstool,
   blueprint-compiler,
   wrapGAppsHook4,
   meson,
@@ -23,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quadrapassel";
-  version = "49.1";
+  version = "49.2.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/quadrapassel/${lib.versions.major finalAttrs.version}/quadrapassel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ttejtndabcTxmAvZN4MkZmF6iX7KoQmPOixZvhdhZQk=";
+    hash = "sha256-pTIKb47ghWKkNsq6TjT3rgQP7cjXL76iJ/cCXZPExrk=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     desktop-file-utils
     pkg-config
-    itstool
     blueprint-compiler
     wrapGAppsHook4
   ];
