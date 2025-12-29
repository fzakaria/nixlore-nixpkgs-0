From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] inkscape: Enable syntax highlighting in XML editor
Date: Mon, 29 Dec 2025 09:11:36 +0000
Message-ID: <474995.patch.311a6a683667@nixpkgs.nixlore.dev>
In-Reply-To: <474995@nixpkgs.nixlore.dev>
References: <474995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474995/commits/311a6a683667475e32bcf0e4e16eda0ef74565a1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was introduced in 1.3 but missed during update:
https://gitlab.com/inkscape/inkscape/-/merge_requests/4885
---
 pkgs/applications/graphics/inkscape/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 4b3ad8215705..d03f7d3bcf36 100644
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
@@ -146,6 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     glibmm
     gsl
     gtkmm3
+    gtksourceview4
     imagemagick
     lcms
     lib2geom
