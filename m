From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvncserver: build without libgcrypt
Date: Thu, 17 Sep 2026 11:16:21 +0000
Message-ID: <564181.patch.a65d55acd5ff@nixpkgs.nixlore.dev>
In-Reply-To: <564181@nixpkgs.nixlore.dev>
References: <564181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564181/commits/a65d55acd5ff200a30e56915ab6cd94f09695ce6
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvncserver/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libvncserver/package.nix b/pkgs/by-name/li/libvncserver/package.nix
index d6e56f6003bd..793d418dd629 100644
--- a/pkgs/by-name/li/libvncserver/package.nix
+++ b/pkgs/by-name/li/libvncserver/package.nix
@@ -7,7 +7,6 @@
   libjpeg,
   openssl,
   zlib,
-  libgcrypt,
   libpng,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
@@ -77,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libjpeg
     openssl
-    libgcrypt
     libpng
   ]
   ++ lib.optionals withSystemd [
