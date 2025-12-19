From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flrig: 2.0.09 -> 2.0.10
Date: Fri, 19 Dec 2025 13:16:10 +0000
Message-ID: <472378.patch.15b253122674@nixpkgs.nixlore.dev>
In-Reply-To: <472378@nixpkgs.nixlore.dev>
References: <472378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472378/commits/15b253122674f05ab5330567c592844ad17cf8f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flrig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
index 968a77ed0ab4..8385c9be5c2d 100644
--- a/pkgs/by-name/fl/flrig/package.nix
+++ b/pkgs/by-name/fl/flrig/package.nix
@@ -9,12 +9,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.0.09";
+  version = "2.0.10";
   pname = "flrig";
 
   src = fetchurl {
     url = "mirror://sourceforge/fldigi/flrig-${version}.tar.gz";
-    sha256 = "sha256-dvUh7PEGKvJ21aw4BFBLKDosE4RVtZPWb9XVHJRk9Z0=";
+    hash = "sha256-al8rh9T//tQQo1s6F2tdBOYO1N4/2lRQefNlbkLvQr0=";
   };
 
   buildInputs = [
