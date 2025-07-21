From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixman: 0.46.2 -> 0.46.4
Date: Mon, 21 Jul 2025 07:39:13 +0000
Message-ID: <427085.patch.eaffffb6919d@nixpkgs.nixlore.dev>
In-Reply-To: <427085@nixpkgs.nixlore.dev>
References: <427085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427085/commits/eaffffb6919d3e9dcb862fa1dee2bf2eef3fefc3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.x.org/archives/xorg-announce/2025-July/003615.html
---
 pkgs/by-name/pi/pixman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index da0beca7c733..f7e58add0a17 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -25,14 +25,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixman";
-  version = "0.46.2";
+  version = "0.46.4";
 
   src = fetchurl {
     urls = [
       "mirror://xorg/individual/lib/pixman-${finalAttrs.version}.tar.gz"
       "https://cairographics.org/releases/pixman-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-Pg3lum41aRaUaj2VgZLxVQXcq4UTR3G/6rTOTim71zM=";
+    hash = "sha256-0JxE68O9W+5wIcefki/o+y+1f3Mg9V6X/5kU0jRqWRw=";
   };
 
   # Raise test timeout, 120s can be slightly exceeded on slower hardware
