From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_alephone:_1.10.1_=E2=86=92_1.11?=
Date: Sat, 20 Sep 2025 17:50:56 +0000
Message-ID: <444720.patch.5fd872ec09dd@nixpkgs.nixlore.dev>
In-Reply-To: <444720@nixpkgs.nixlore.dev>
References: <444720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444720/commits/5fd872ec09ddb3e3d79f5e491a91248b6a53cb94
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alephone/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index feab326ee464..1442f6c5263f 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -28,6 +28,7 @@
   zlib,
   zziplib,
   testers,
+  asio,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,15 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
     "icons"
   ];
   pname = "alephone";
-  version = "1.10.1";
+  version = "1.11";
 
   src = fetchurl {
     url =
       let
-        date = "20250302";
+        date = "20250829";
       in
       "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${date}/AlephOne-${date}.tar.bz2";
-    hash = "sha256-Jn8357JYR6cWISDxzYutLTWBDMTv0h923cSFf+RU8V8=";
+    hash = "sha256-58RHA0qjXdhcpoNt2DZwNMT0USqg0U6XgdcDOUYJiAY=";
   };
 
   nativeBuildInputs = [
@@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     speex
     zlib
     zziplib
+    asio
   ];
 
   configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ];
