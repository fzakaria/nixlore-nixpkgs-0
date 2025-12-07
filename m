From: "Xinyao Zhang" <zhangxy_2023@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaybg: enable support for jxl images
Date: Sun, 07 Dec 2025 14:58:18 +0000
Message-ID: <468698.patch.06d96a72d83d@nixpkgs.nixlore.dev>
In-Reply-To: <468698@nixpkgs.nixlore.dev>
References: <468698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468698/commits/06d96a72d83de7132520c4f61e16bb322b5c95e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee784d6d796658b25d040f3dd026c0ea75682786)
---
 pkgs/by-name/sw/swaybg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 48af7410eb36..b019b1411c8a 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -15,6 +15,7 @@
   wayland-scanner,
   wrapGAppsNoGuiHook,
   librsvg,
+  libjxl,
 }:
 
 stdenv.mkDerivation rec {
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
         extraLoaders = [
           librsvg
           webp-pixbuf-loader
+          libjxl
         ];
       }
     }"
