From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvisio: 0.1.10 -> 0.1.11
Date: Thu, 28 May 2026 11:40:31 +0000
Message-ID: <525184.patch.74dd8995179d@nixpkgs.nixlore.dev>
In-Reply-To: <525184@nixpkgs.nixlore.dev>
References: <525184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525184/commits/74dd8995179d20a8f3ad756f56ddbe35a8bbe06f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26021e8db07813b03d513afce3a0cdd03251cb02)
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
