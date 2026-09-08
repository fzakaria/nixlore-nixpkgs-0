From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viewnior: Add avif, heic, and jxl image support
Date: Tue, 08 Sep 2026 16:36:35 +0000
Message-ID: <561322.patch.5f1eb6c5786a@nixpkgs.nixlore.dev>
In-Reply-To: <561322@nixpkgs.nixlore.dev>
References: <561322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561322/commits/5f1eb6c5786abf07e07fadd470619d6fe31f7e03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9d4e051f999c072675b4c608da535d63174eb54)
---
 pkgs/by-name/vi/viewnior/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index ab06f10d4cfb..f71eca8f98d7 100644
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
