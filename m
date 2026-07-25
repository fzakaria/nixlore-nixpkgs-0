From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buzztrax: switch from gtk2 to gtk3
Date: Sat, 25 Jul 2026 08:35:13 +0000
Message-ID: <545535.patch.7b882f05f2c7@nixpkgs.nixlore.dev>
In-Reply-To: <545535@nixpkgs.nixlore.dev>
References: <545535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545535/commits/7b882f05f2c7a64ffd666c1b00a53d6c123087ed
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buzztrax/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buzztrax/package.nix b/pkgs/by-name/bu/buzztrax/package.nix
index bab43b337694..e028a0e9b3b9 100644
--- a/pkgs/by-name/bu/buzztrax/package.nix
+++ b/pkgs/by-name/bu/buzztrax/package.nix
@@ -13,7 +13,7 @@
   clutter-gtk,
   gst_all_1,
   glib,
-  gtk2,
+  gtk3,
   libgsf,
   libxml2,
   fluidsynth,
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
     glib
-    gtk2
+    gtk3
     libgsf
     libxml2
     # optional packages
