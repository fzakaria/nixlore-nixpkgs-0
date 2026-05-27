From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvisio: 0.1.10 -> 0.1.11
Date: Wed, 27 May 2026 04:19:58 +0000
Message-ID: <524682.patch.26021e8db078@nixpkgs.nixlore.dev>
In-Reply-To: <524682@nixpkgs.nixlore.dev>
References: <524682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524682/commits/26021e8db07813b03d513afce3a0cdd03251cb02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvisio/package.nix b/pkgs/by-name/li/libvisio/package.nix
index c95d8bfb9924..21d1b873eb80 100644
--- a/pkgs/by-name/li/libvisio/package.nix
+++ b/pkgs/by-name/li/libvisio/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvisio";
-  version = "0.1.10";
+  version = "0.1.11";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libvisio/libvisio-${finalAttrs.version}.tar.xz";
-    hash = "sha256-np7/dREtTZLZImKtf8JZnCHib4/FulSQDv3IPAUB5HI=";
+    hash = "sha256-Km79QLbZ28tw+6O+UxEjZogrqXtXFR3zaY36R4yNjdM=";
   };
 
   strictDeps = true;
