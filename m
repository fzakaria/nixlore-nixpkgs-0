From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] gnome-tecla: 50.0 -> 51.beta
Date: Thu, 03 Sep 2026 11:49:09 +0000
Message-ID: <559510.patch.9eeb317b5fc8@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/9eeb317b5fc8e3b5b71ee95f63efb62dee5da25e
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/tecla/-/compare/50.0...51.beta
---
 pkgs/by-name/gn/gnome-tecla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-tecla/package.nix b/pkgs/by-name/gn/gnome-tecla/package.nix
index cd095dddf795..7457e6697b34 100644
--- a/pkgs/by-name/gn/gnome-tecla/package.nix
+++ b/pkgs/by-name/gn/gnome-tecla/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tecla";
-  version = "50.0";
+  version = "51.beta";
 
   src = fetchurl {
     url = "mirror://gnome/sources/tecla/${lib.versions.major finalAttrs.version}/tecla-${finalAttrs.version}.tar.xz";
-    hash = "sha256-JUKsskhQCC4Mz2qhevllHbcdIvDiM/2/XtDP/i5FvAY=";
+    hash = "sha256-7Je/lzDiMHsqOTbxbOkDaEh9I/3F4wg8sHJozEWBP7g=";
   };
 
   nativeBuildInputs = [
