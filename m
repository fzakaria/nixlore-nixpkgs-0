From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: 7.99 -> 7.991
Date: Fri, 07 Aug 2026 00:45:10 +0000
Message-ID: <550056.patch.f4d730636f23@nixpkgs.nixlore.dev>
In-Reply-To: <550056@nixpkgs.nixlore.dev>
References: <550056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550056/commits/f4d730636f2348e085e9cf428519d5be078de1bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index b3b8f59ef225..296f4dd4efc6 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmap";
-  version = "7.99";
+  version = "7.991";
 
   src = fetchurl {
     url = "https://nmap.org/dist/nmap-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-31Ekkv/RCOU6J6BvJthjW76J4OVpRV3I/+8FjANdUbI=";
+    hash = "sha256-pdUH8pQ3vvO+3Udx/5qqj8HCoQnduh9bHPEgJ0VpKb4=";
   };
 
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
