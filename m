From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmicrohttpd: drop libgcrypt
Date: Wed, 16 Sep 2026 00:31:14 +0000
Message-ID: <563739.patch.b755abea8fda@nixpkgs.nixlore.dev>
In-Reply-To: <563739@nixpkgs.nixlore.dev>
References: <563739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563739/commits/b755abea8fdaa142fb21e5145f46d20cf2045870
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmicrohttpd/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libmicrohttpd/generic.nix b/pkgs/development/libraries/libmicrohttpd/generic.nix
index fd1fa25ee207..d248810f6701 100644
--- a/pkgs/development/libraries/libmicrohttpd/generic.nix
+++ b/pkgs/development/libraries/libmicrohttpd/generic.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  libgcrypt,
   curl,
   gnutls,
   pkg-config,
@@ -24,7 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    libgcrypt
     curl
     gnutls
     libiconv
