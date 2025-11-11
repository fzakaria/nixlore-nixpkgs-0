From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nspr: 4.38 -> 4.38.2
Date: Tue, 11 Nov 2025 22:43:04 +0000
Message-ID: <460793.patch.13edef035739@nixpkgs.nixlore.dev>
In-Reply-To: <460793@nixpkgs.nixlore.dev>
References: <460793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460793/commits/13edef035739e46c90830b3694d90edaee80336e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://groups.google.com/a/mozilla.org/g/dev-tech-crypto/c/V7GVSScpn5w
https://groups.google.com/a/mozilla.org/g/dev-tech-crypto/c/qFuz87KunGc
---
 pkgs/by-name/ns/nspr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 94327e147522..d16052a7603c 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nspr";
-  version = "4.38";
+  version = "4.38.2";
 
   src = fetchurl {
     url = "mirror://mozilla/nspr/releases/v${version}/src/nspr-${version}.tar.gz";
-    hash = "sha256-cu5z/8xu9ecGll+FXs9HDsOYbD4YjhKoqABudvazGm8=";
+    hash = "sha256-5Akvrqt3vcmzLbERPkIVlI7naOJsRmbbO1pgs18skQU=";
   };
 
   patches = [
