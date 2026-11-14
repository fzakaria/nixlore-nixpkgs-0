From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.drbd: 9.3.3 -> 9.3.4
Date: Sat, 14 Nov 2026 08:28:24 +0000
Message-ID: <588015.patch.de946faba0ad@nixpkgs.nixlore.dev>
In-Reply-To: <588015@nixpkgs.nixlore.dev>
References: <588015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588015/commits/de946faba0ad88a8d8ed9de8b28966ae4ddc75a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drbd/driver.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drbd/driver.nix b/pkgs/by-name/dr/drbd/driver.nix
index b825ef4615f3..5889873d839b 100644
--- a/pkgs/by-name/dr/drbd/driver.nix
+++ b/pkgs/by-name/dr/drbd/driver.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drbd";
-  version = "9.3.3";
+  version = "9.3.4";
 
   src = fetchurl {
     url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-p7+wFgcMMd8cc4VpyozF5fwzfdRJFH979i50bYfTjyE=";
+    hash = "sha256-ot5Lf/xD/autAbC/coO5EOtkAbD3iOM6Za6U/AWIVFw=";
   };
 
   hardeningDisable = [ "pic" ];
