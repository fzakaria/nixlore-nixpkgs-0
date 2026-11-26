From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.drbd: 9.3.4 -> 9.3.5
Date: Thu, 26 Nov 2026 07:22:21 +0000
Message-ID: <593470.patch.22ac3b265215@nixpkgs.nixlore.dev>
In-Reply-To: <593470@nixpkgs.nixlore.dev>
References: <593470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593470/commits/22ac3b265215de537c38848f5b679ac616d0316c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drbd/driver.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drbd/driver.nix b/pkgs/by-name/dr/drbd/driver.nix
index 5889873d839b..3fcada48985a 100644
--- a/pkgs/by-name/dr/drbd/driver.nix
+++ b/pkgs/by-name/dr/drbd/driver.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.3.4";
+  version = "9.3.5";
 
   src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ot5Lf/xD/autAbC/coO5EOtkAbD3iOM6Za6U/AWIVFw=";
+    hash = "sha256-kVO5b+s8nketPeMcLrD4tfauBIb/b8rVWjc4y3WDHqE=";
   };
 
   hardeningDisable = [ "pic" ];
