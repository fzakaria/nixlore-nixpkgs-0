From: "ThwyIgo" <thiagopachecorocha@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshtasticd: Remove unnecessary dependencies
Date: Thu, 08 Jan 2026 16:34:14 +0000
Message-ID: <478129.patch.514beababba9@nixpkgs.nixlore.dev>
In-Reply-To: <478129@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129/commits/514beababba9bb98e552905aec9f1eb61a4773ad
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies propagated by ulfius removed.
---
 pkgs/by-name/me/meshtasticd/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/me/meshtasticd/package.nix b/pkgs/by-name/me/meshtasticd/package.nix
index 7a9ec6d4a12a..8c7a1efa6c16 100644
--- a/pkgs/by-name/me/meshtasticd/package.nix
+++ b/pkgs/by-name/me/meshtasticd/package.nix
@@ -16,13 +16,6 @@
   libuv,
   libxkbcommon,
   ulfius,
-  openssl,
-  gnutls,
-  jansson,
-  zlib,
-  libmicrohttpd,
-  orcania,
-  yder,
   yaml-cpp,
   udevCheckHook,
   versionCheckHook,
@@ -73,22 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bluez
-    gnutls
     i2c-tools
-    jansson
     libX11
     libgpiod_1
     libinput
-    libmicrohttpd
     libusb1
     libuv
     libxkbcommon
-    openssl
-    orcania
     ulfius
     yaml-cpp
-    yder
-    zlib
   ];
 
   preConfigure = ''
