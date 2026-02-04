From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inkscape: Enable syntax highlighting in XML editor
Date: Wed, 04 Feb 2026 07:29:08 +0000
Message-ID: <486839.patch.dd3395b62f9d@nixpkgs.nixlore.dev>
In-Reply-To: <486839@nixpkgs.nixlore.dev>
References: <486839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486839/commits/dd3395b62f9dc88f243ec081d87edec83dc8b5bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was introduced in 1.3 but missed during update:
https://gitlab.com/inkscape/inkscape/-/merge_requests/4885

(cherry picked from commit 311a6a683667475e32bcf0e4e16eda0ef74565a1)
---
 pkgs/applications/graphics/inkscape/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 329353210fe5..8fd685dd7ce1 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -19,6 +19,7 @@
   gspell,
   gtk-mac-integration,
   gtkmm3,
+  gtksourceview4,
   gdk-pixbuf,
   imagemagick,
   lcms,
@@ -166,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     glibmm
     gsl
     gtkmm3
+    gtksourceview4
     imagemagick
     lcms
     lib2geom
