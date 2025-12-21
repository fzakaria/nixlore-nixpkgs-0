From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] xfce.tumbler: Enable libopenraw support
Date: Sun, 21 Dec 2025 14:51:32 +0000
Message-ID: <472972.patch.a1f5b2394714@nixpkgs.nixlore.dev>
In-Reply-To: <472972@nixpkgs.nixlore.dev>
References: <472972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472972/commits/a1f5b23947147fc8c5965305d5c80ace7c6230d7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libopenraw is not packaged when the TODO is added.
---
 pkgs/desktops/xfce/core/tumbler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/tumbler/default.nix b/pkgs/desktops/xfce/core/tumbler/default.nix
index 2817bcfaa319..d5c94785967b 100644
--- a/pkgs/desktops/xfce/core/tumbler/default.nix
+++ b/pkgs/desktops/xfce/core/tumbler/default.nix
@@ -9,6 +9,7 @@
   libgsf,
   libheif,
   libjxl,
+  libopenraw,
   librsvg,
   poppler,
   gst_all_1,
@@ -16,8 +17,6 @@
   libxfce4util,
 }:
 
-# TODO: add libopenraw
-
 mkXfceDerivation {
   category = "xfce";
   pname = "tumbler";
@@ -34,6 +33,7 @@ mkXfceDerivation {
     gst_all_1.gst-plugins-base
     libgepub # optional EPUB thumbnailer support
     libgsf
+    libopenraw
     poppler # technically the glib binding
   ];
 
