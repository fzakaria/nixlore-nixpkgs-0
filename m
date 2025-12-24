From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libnbd: 1.22.1 -> 1.24.0
Date: Wed, 24 Dec 2025 22:09:26 +0000
Message-ID: <473940.patch.d5e4a0219f8f@nixpkgs.nixlore.dev>
In-Reply-To: <473940@nixpkgs.nixlore.dev>
References: <473940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473940/commits/d5e4a0219f8ff80fa1817799f3e994231cb7b461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index b53141bc3359..f83c08227448 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libnbd";
-  version = "1.22.1";
+  version = "1.24.0";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/libnbd/${lib.versions.majorMinor version}-stable/${pname}-${version}.tar.gz";
-    hash = "sha256-9oVJrU2YcXGnKaDf8SoHKGtG7vpH5355/DKIiYrchHI=";
+    hash = "sha256-9b2v1mGN3iPwcYrVlNY4kKbm2Mqh5LAPOkNccAQX5u8=";
   };
 
   nativeBuildInputs = [
