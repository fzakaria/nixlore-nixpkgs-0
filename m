From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdnav: 6.1.1 -> 7.0.0
Date: Sat, 13 Dec 2025 09:09:32 +0000
Message-ID: <470391.patch.b4b21cf15fec@nixpkgs.nixlore.dev>
In-Reply-To: <470391@nixpkgs.nixlore.dev>
References: <470391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470391/commits/b4b21cf15fec0e86619061ac04a7830e6ff53159
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/libraries/libdvdnav/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libdvdnav/default.nix b/pkgs/development/libraries/libdvdnav/default.nix
index 5c6e4913ac68..95feec64b7e5 100644
--- a/pkgs/development/libraries/libdvdnav/default.nix
+++ b/pkgs/development/libraries/libdvdnav/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libdvdnav";
-  version = "6.1.1";
+  version = "7.0.0";
 
   src = fetchurl {
-    url = "http://get.videolan.org/libdvdnav/${version}/libdvdnav-${version}.tar.bz2";
-    sha256 = "sha256-wZGnR1lH0yP/doDPksD7G+gjdwGIXzdlbGTQTpjRjUg=";
+    url = "http://get.videolan.org/libdvdnav/${version}/libdvdnav-${version}.tar.xz";
+    sha256 = "sha256-oqGPWtNtEzx0v5EGtkRYBvolOwkUGkY5JVA5S2R7Ih4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
