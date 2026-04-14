From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole-ftl: 6.4.1 -> 6.6
Date: Tue, 14 Apr 2026 03:02:11 +0000
Message-ID: <509803.patch.4bbd310302cc@nixpkgs.nixlore.dev>
In-Reply-To: <509803@nixpkgs.nixlore.dev>
References: <509803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509803/commits/4bbd310302cce7e0806f152cfa6f94135206ab0a
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/507935
Resolves https://github.com/NixOS/nixpkgs/issues/507920
Resolves https://github.com/NixOS/nixpkgs/issues/507915
Resolves https://github.com/NixOS/nixpkgs/issues/507912
Resolves https://github.com/NixOS/nixpkgs/issues/507905
Resolves https://github.com/NixOS/nixpkgs/issues/507898
---
 pkgs/by-name/pi/pihole-ftl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index 8cc21edf6fda..bb4ef335b081 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -5,7 +5,7 @@
   lib,
   libidn2,
   libunistring,
-  mbedtls,
+  mbedtls_4,
   ncurses,
   nettle,
   nix-update-script,
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pihole-ftl";
-  version = "6.4.1";
+  version = "6.6";
 
   src = fetchFromGitHub {
     owner = "pi-hole";
     repo = "FTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OpbBd+HS/gwcWNe/6VB3glout1sifJ8o5EnKuXfyZ/o=";
+    hash = "sha256-ZaGiGhROgX9Rwwbqx6sRwTnqNA4yXs+Y4QN2VF/9IsI=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     libidn2
     libunistring
-    mbedtls
+    mbedtls_4
     ncurses
     nettle
     readline
