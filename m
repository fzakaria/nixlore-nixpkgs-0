From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viewnior: Add avif, heic, and jxl image support
Date: Sat, 05 Sep 2026 22:54:17 +0000
Message-ID: <560347.patch.e9d4e051f999@nixpkgs.nixlore.dev>
In-Reply-To: <560347@nixpkgs.nixlore.dev>
References: <560347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560347/commits/e9d4e051f999c072675b4c608da535d63174eb54
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viewnior/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index b99445e9c3b4..d8bf0b8145cb 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -20,6 +20,9 @@
   webp-pixbuf-loader,
   gnome,
   librsvg,
+  libavif,
+  libheif,
+  libjxl,
 }:
 
 stdenv.mkDerivation {
@@ -63,6 +66,9 @@ stdenv.mkDerivation {
         extraLoaders = [
           webp-pixbuf-loader
           librsvg
+          libavif
+          libheif.lib
+          libjxl
         ];
       }
     }"
