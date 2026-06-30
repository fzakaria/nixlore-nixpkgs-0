From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/14]_gnome-nibbles:_4.5.1_=E2=86=92_4.5.2?=
Date: Tue, 30 Jun 2026 14:34:07 +0000
Message-ID: <537081.patch.12c48da7be83@nixpkgs.nixlore.dev>
In-Reply-To: <537081@nixpkgs.nixlore.dev>
References: <537081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537081/commits/12c48da7be83deac70fed157cf51dc38d6f2ef82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-nibbles/-/compare/4.5.1...4.5.2
(cherry picked from commit bbfadae61b5305c96bfbafc6dfde29c4dd676a04)
---
 pkgs/by-name/gn/gnome-nibbles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-nibbles/package.nix b/pkgs/by-name/gn/gnome-nibbles/package.nix
index 8938be27fcf2..baa3797da150 100644
--- a/pkgs/by-name/gn/gnome-nibbles/package.nix
+++ b/pkgs/by-name/gn/gnome-nibbles/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-nibbles";
-  version = "4.5.1";
+  version = "4.5.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-nibbles/${lib.versions.majorMinor finalAttrs.version}/gnome-nibbles-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hLrSgl05uL9wHvZEqrFrLcfnK7Q+P4cC0j7slhPSljc=";
+    hash = "sha256-dnKdO1Ys14Yq0wWQw71A/SUfnUu1xTuqhBUBl/Ixpfo=";
   };
 
   nativeBuildInputs = [
