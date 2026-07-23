From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightgear: remove unused pcre dependency
Date: Thu, 23 Jul 2026 21:51:39 +0000
Message-ID: <545043.patch.dace4d93f11f@nixpkgs.nixlore.dev>
In-Reply-To: <545043@nixpkgs.nixlore.dev>
References: <545043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545043/commits/dace4d93f11f74583620d54dcf61c4f3ae498f1b
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
index 655fa0ed57d9..4a9083663f81 100644
--- a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
+++ b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
@@ -9,7 +9,6 @@
   fetchurl,
   glib,
   libxml2,
-  pcre,
   zlib,
   libjpeg,
   giflib,
@@ -53,7 +52,6 @@ stdenv.mkDerivation {
     ++ [
       glib
       libxml2
-      pcre
       zlib
       libjpeg
       giflib
