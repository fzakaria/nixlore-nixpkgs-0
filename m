From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hydrogen: remove lash
Date: Fri, 02 Jan 2026 12:51:21 +0000
Message-ID: <476232.patch.93370aee7647@nixpkgs.nixlore.dev>
In-Reply-To: <476232@nixpkgs.nixlore.dev>
References: <476232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476232/commits/93370aee764778f119297268ed11830f376c373b
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lash has not been maintained upstream since 2009, and it doesn't build
with GCC 15
---
 pkgs/by-name/hy/hydrogen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydrogen/package.nix b/pkgs/by-name/hy/hydrogen/package.nix
index d8388fe5320f..c51d87be431b 100644
--- a/pkgs/by-name/hy/hydrogen/package.nix
+++ b/pkgs/by-name/hy/hydrogen/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   alsa-lib,
   ladspa-sdk,
-  lash,
   libarchive,
   libjack2,
   liblo,
@@ -35,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     ladspa-sdk
-    lash
     libarchive
     libjack2
     liblo
