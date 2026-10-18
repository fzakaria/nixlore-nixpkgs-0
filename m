From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-artwork: 1.9.4 -> 1.9.9
Date: Sun, 18 Oct 2026 01:00:09 +0000
Message-ID: <575455.patch.e027907cb4c3@nixpkgs.nixlore.dev>
In-Reply-To: <575455@nixpkgs.nixlore.dev>
References: <575455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575455/commits/e027907cb4c3afd8f48cdb4655848a4ffb035f9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-artwork/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-artwork/package.nix b/pkgs/by-name/mi/mint-artwork/package.nix
index 30e841bc6815..7cbb3aadd01e 100644
--- a/pkgs/by-name/mi/mint-artwork/package.nix
+++ b/pkgs/by-name/mi/mint-artwork/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mint-artwork";
-  version = "1.9.4";
+  version = "1.9.9";
 
   src = fetchurl {
     urls = [
       "http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
-      "https://web.archive.org/web/20261007095334/http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
+      "https://web.archive.org/web/20261202130025/http://packages.linuxmint.com/pool/main/m/mint-artwork/mint-artwork_${finalAttrs.version}.tar.xz"
     ];
-    hash = "sha256-GofkGgAaLsvZ2zMe080Oq3JSl2Z1m5L1oGctw/LFKhw=";
+    hash = "sha256-0rTeboRmW+2SgvK+3i+3D68Nm056JeVDXB2JrjOK1Xo=";
   };
 
   nativeBuildInputs = [
