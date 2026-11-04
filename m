From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libastyle: 3.6.20 -> 3.6.21
Date: Wed, 04 Nov 2026 01:18:14 +0000
Message-ID: <582943.patch.edde72ef93f2@nixpkgs.nixlore.dev>
In-Reply-To: <582943@nixpkgs.nixlore.dev>
References: <582943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582943/commits/edde72ef93f21fcd9193509b1e045c06d55552c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astyle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index 9f30db58d69e..73c4fa9f2f6e 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "astyle";
-  version = "3.6.20";
+  version = "3.6.21";
 
   src = fetchurl {
     url = "mirror://sourceforge/astyle/astyle-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-sFjz4XYzTbplR3/RJhBdPfTquelU6rHHa1aM1TcM++k=";
+    hash = "sha256-JyPkO8D7RTlCo5QTNoMiL9hbEUPuauCx97Wx2zjfMc0=";
   };
 
   nativeBuildInputs = [ cmake ];
