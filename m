From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/59] krita: disable libkdcraw
Date: Sat, 02 Aug 2025 07:02:09 +0000
Message-ID: <430298.patch.4c82b088d2b0@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/4c82b088d2b049e279ccbc48a356a72d9b12bb06
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be removed as part of Gear 5, we should build the Gear 6
version for Qt5 instead if people want to edit RAW images in Krita.
---
 pkgs/by-name/kr/krita/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita/generic.nix b/pkgs/by-name/kr/krita/generic.nix
index 0d2ff279db41..cb34f8c16d24 100644
--- a/pkgs/by-name/kr/krita/generic.nix
+++ b/pkgs/by-name/kr/krita/generic.nix
@@ -27,7 +27,7 @@
   fribidi,
   libaom,
   libheif,
-  libkdcraw,
+  #libkdcraw,
   lcms2,
   gsl,
   openexr,
@@ -109,7 +109,7 @@ mkDerivation rec {
     lager
     libaom
     libheif
-    libkdcraw
+    #libkdcraw
     giflib
     libjxl
     mlt
