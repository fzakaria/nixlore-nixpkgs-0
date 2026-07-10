From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinc: 1.0.36 -> 1.0.37
Date: Fri, 10 Jul 2026 01:34:06 +0000
Message-ID: <540173.patch.e621cf21402d@nixpkgs.nixlore.dev>
In-Reply-To: <540173@nixpkgs.nixlore.dev>
References: <540173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540173/commits/e621cf21402dd091e3164da759dddb954bcf12a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinc/package.nix b/pkgs/by-name/ti/tinc/package.nix
index 90a633dd49a4..70a68be19720 100644
--- a/pkgs/by-name/ti/tinc/package.nix
+++ b/pkgs/by-name/ti/tinc/package.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.36";
+  version = "1.0.37";
   pname = "tinc";
 
   src = fetchurl {
     url = "https://www.tinc-vpn.org/packages/tinc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QPc7s/rMSA7/4OdxRCpwb/BIjt6npfJQXUzLKqgWMQg=";
+    hash = "sha256-9jt+IcMsTGN1dthfNr3SjqZ4taoX+tAkJ2Rd6jDlKsc=";
   };
 
   buildInputs = [
