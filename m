From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udns: 0.6 -> 0.7
Date: Mon, 26 Oct 2026 01:43:59 +0000
Message-ID: <579044.patch.ee8655a258ca@nixpkgs.nixlore.dev>
In-Reply-To: <579044@nixpkgs.nixlore.dev>
References: <579044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579044/commits/ee8655a258ca0ab4ab0c301453381e62d364e20f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ud/udns/package.nix b/pkgs/by-name/ud/udns/package.nix
index 96777492343b..dbaecfc22340 100644
--- a/pkgs/by-name/ud/udns/package.nix
+++ b/pkgs/by-name/ud/udns/package.nix
@@ -5,11 +5,11 @@
 }:
 
 # this expression is mostly based on debian's packaging
-# https://tracker.debian.org/media/packages/u/udns/rules-0.6-1
+# https://tracker.debian.org/media/packages/u/udns/rules-0.7-1
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "udns";
-  version = "0.6";
+  version = "0.7";
 
   configurePhase = "./configure --enable-ipv6";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.corpit.ru/mjt/udns/udns-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-aWotDVGNqYXZdaZeEdFm8/V829HUI3aguFMH9JYBxug=";
+    sha256 = "sha256-ad813EK20RcQzhq99KDhYT/rqPygCfnJqT0XFpJsysM=";
   };
 
   # udns uses a very custom build and hardcodes a .so name in a few places.
