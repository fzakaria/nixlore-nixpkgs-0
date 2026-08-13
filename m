From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-tools: 1.2.14 -> 1.2.15
Date: Thu, 13 Aug 2026 04:21:11 +0000
Message-ID: <552113.patch.f418fad650fc@nixpkgs.nixlore.dev>
In-Reply-To: <552113@nixpkgs.nixlore.dev>
References: <552113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552113/commits/f418fad650fc233e8787239a50fa28f12e85dcdd
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 1.2.15, envy24control requires GTK 4
---
 pkgs/by-name/al/alsa-tools/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-tools/package.nix b/pkgs/by-name/al/alsa-tools/package.nix
index 8d5c11337336..6a34e630b44f 100644
--- a/pkgs/by-name/al/alsa-tools/package.nix
+++ b/pkgs/by-name/al/alsa-tools/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   fltk_1_3,
   gtk3,
+  gtk4,
   makeWrapper,
   pkg-config,
   psmisc,
@@ -12,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alsa-tools";
-  version = "1.2.14";
+  version = "1.2.15";
 
   src = fetchurl {
     url = "mirror://alsa/tools/alsa-tools-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-+u9v3TnsecmlRz3GOqG2Mxv3ZkqdRSoKgZjOxwFsvG8=";
+    hash = "sha256-gASY01IzZy72f0v3TMbh034f5wwFQOLS4GLyMZ57Xfc=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     fltk_1_3
     gtk3
+    gtk4
     psmisc
   ];
 
