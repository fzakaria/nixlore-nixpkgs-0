From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mint-artwork: 1.9.3 -> 1.9.4
Date: Wed, 07 Oct 2026 10:13:24 +0000
Message-ID: <571259.patch.812e8794be83@nixpkgs.nixlore.dev>
In-Reply-To: <571259@nixpkgs.nixlore.dev>
References: <571259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571259/commits/812e8794be83de1fa29e7a77c561d7c71163c6f3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will package velocitty before Cinnamon 6.8.
---
 pkgs/by-name/mi/mint-artwork/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-artwork/package.nix b/pkgs/by-name/mi/mint-artwork/package.nix
index e2214460388c..30e841bc6815 100644
--- a/pkgs/by-name/mi/mint-artwork/package.nix
+++ b/pkgs/by-name/mi/mint-artwork/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mint-artwork";
-  version = "1.9.3";
+  version = "1.9.4";
 
   src = fetchurl {
     urls = [
       "http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
-      "https://web.archive.org/web/20251218152602/http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
+      "https://web.archive.org/web/20261007095334/http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
     ];
-    hash = "sha256-XH3RZq9ls0e9mM7cZhCSkNMUwMJyBeFTdfn006PaqNg=";
+    hash = "sha256-GofkGgAaLsvZ2zMe080Oq3JSl2Z1m5L1oGctw/LFKhw=";
   };
 
   nativeBuildInputs = [
