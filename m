From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/17]_gnome-user-docs:_50.0_=E2=86=92_50.2?=
Date: Tue, 09 Jun 2026 21:56:42 +0000
Message-ID: <530103.patch.391ebae7949f@nixpkgs.nixlore.dev>
In-Reply-To: <530103@nixpkgs.nixlore.dev>
References: <530103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530103/commits/391ebae7949f74f690b52fb159c116a95c930132
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-user-docs/-/compare/50.0...50.2
---
 pkgs/by-name/gn/gnome-user-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-user-docs/package.nix b/pkgs/by-name/gn/gnome-user-docs/package.nix
index 246b3cd0420c..6327615c371b 100644
--- a/pkgs/by-name/gn/gnome-user-docs/package.nix
+++ b/pkgs/by-name/gn/gnome-user-docs/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-user-docs";
-  version = "50.0";
+  version = "50.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-user-docs/${lib.versions.major finalAttrs.version}/gnome-user-docs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6OIzJBhMfphcUE8F9tnGNCDJqdH2Tv3l2iqBEjYHL3g=";
+    hash = "sha256-g0hj2RYYmuE/clYr6B04FyMuE20NN+w3aBERH/oVlUI=";
   };
 
   nativeBuildInputs = [
