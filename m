From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/17]_gnome-text-editor:_50.0_=E2=86=92_50.1?=
Date: Tue, 16 Jun 2026 18:21:56 +0000
Message-ID: <532400.patch.681017927c66@nixpkgs.nixlore.dev>
In-Reply-To: <532400@nixpkgs.nixlore.dev>
References: <532400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532400/commits/681017927c66ac7677d675c8e873c61902b656dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-text-editor/-/compare/50.0...50.1
(cherry picked from commit f1407811b9b0e5e0b7b27dd19b8cd3f5bf99c4d4)
---
 pkgs/by-name/gn/gnome-text-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-text-editor/package.nix b/pkgs/by-name/gn/gnome-text-editor/package.nix
index ffafb849bb03..8c8fb7beaaaf 100644
--- a/pkgs/by-name/gn/gnome-text-editor/package.nix
+++ b/pkgs/by-name/gn/gnome-text-editor/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-text-editor";
-  version = "50.0";
+  version = "50.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-text-editor/${lib.versions.major finalAttrs.version}/gnome-text-editor-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ncKZ2k2qCFQjtdSNtZ8AIa1V50FDpcuKsuX/4Xln9Fs=";
+    hash = "sha256-9oA2sJ03j6qIO/6Tbkecb/NwJ8L/7RAdr5Et9wxR0OY=";
   };
 
   nativeBuildInputs = [
