From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netpbm: 11.16.4 -> 11.16.7
Date: Wed, 25 Nov 2026 16:51:47 +0000
Message-ID: <593160.patch.39fb04972b4c@nixpkgs.nixlore.dev>
In-Reply-To: <593160@nixpkgs.nixlore.dev>
References: <593160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593160/commits/39fb04972b4c0f2f51045e97e68eba4dfcd71b45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netpbm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netpbm/package.nix b/pkgs/by-name/ne/netpbm/package.nix
index 29fadb554a59..426dee704221 100644
--- a/pkgs/by-name/ne/netpbm/package.nix
+++ b/pkgs/by-name/ne/netpbm/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Determine version and revision from:
   # https://sourceforge.net/p/netpbm/code/HEAD/log/?path=/advanced
   pname = "netpbm";
-  version = "11.16.4";
+  version = "11.16.7";
 
   outputs = [
     "bin"
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/netpbm/code/advanced";
-    rev = "5468";
-    hash = "sha256-1tqKiUgz5w1t1/Cwsl97LktZ1bYWuTR9Rnbad6mBSeM=";
+    rev = "5519";
+    hash = "sha256-LxFwFqIBZMmetlzBwgoz/ZXepbHga+6t0ihR+HFdsyU=";
   };
 
   nativeBuildInputs = [
