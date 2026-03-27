From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap: 7.98 -> 7.99
Date: Fri, 27 Mar 2026 12:42:41 +0000
Message-ID: <504090.patch.386c0b5b6a1e@nixpkgs.nixlore.dev>
In-Reply-To: <504090@nixpkgs.nixlore.dev>
References: <504090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504090/commits/386c0b5b6a1e833c0dd4ef152902fc09b0650f4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmap/package.nix b/pkgs/by-name/nm/nmap/package.nix
index f141e7f8fe4d..c4c3b232b87b 100644
--- a/pkgs/by-name/nm/nmap/package.nix
+++ b/pkgs/by-name/nm/nmap/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmap";
-  version = "7.98";
+  version = "7.99";
 
   src = fetchurl {
     url = "https://nmap.org/dist/nmap-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-zoRzE+qunlyfIXCOQtKre1bH4OuIA3KaMJL1iIbYl+Y=";
+    hash = "sha256-31Ekkv/RCOU6J6BvJthjW76J4OVpRV3I/+8FjANdUbI=";
   };
 
   prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
