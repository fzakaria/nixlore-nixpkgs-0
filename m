From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flrig: 2.0.10 -> 2.0.12
Date: Fri, 31 Jul 2026 00:46:26 +0000
Message-ID: <547603.patch.c8729c462420@nixpkgs.nixlore.dev>
In-Reply-To: <547603@nixpkgs.nixlore.dev>
References: <547603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547603/commits/c8729c462420da20ee0ef50ff48c3958adc3a9ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flrig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
index 8385c9be5c2d..0e39a0ccb4a8 100644
--- a/pkgs/by-name/fl/flrig/package.nix
+++ b/pkgs/by-name/fl/flrig/package.nix
@@ -9,12 +9,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.0.10";
+  version = "2.0.12";
   pname = "flrig";
 
   src = fetchurl {
     url = "mirror://sourceforge/fldigi/flrig-${version}.tar.gz";
-    hash = "sha256-al8rh9T//tQQo1s6F2tdBOYO1N4/2lRQefNlbkLvQr0=";
+    hash = "sha256-wW3AB7aOe+Xas2M4EIXQvFyIQpBhFuzZ4W7nXJ1azL8=";
   };
 
   buildInputs = [
