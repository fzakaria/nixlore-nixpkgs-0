From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-bare: unpin mbedtls 2
Date: Wed, 22 Oct 2025 20:30:40 +0000
Message-ID: <454669.patch.efe01b4f93f6@nixpkgs.nixlore.dev>
In-Reply-To: <454669@nixpkgs.nixlore.dev>
References: <454669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454669/commits/efe01b4f93f6e66be5fbb157e5da23c281e639ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32b9451d76953fdf8efa506b11db9559641e750b)
---
 pkgs/by-name/re/retroarch-bare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index c540f52629e8..f22c849b5671 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -22,7 +22,7 @@
   libxml2,
   libXxf86vm,
   makeBinaryWrapper,
-  mbedtls_2,
+  mbedtls,
   libgbm,
   nixosTests,
   nvidia_cg_toolkit,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     libGL
     libGLU
     libxml2
-    mbedtls_2
+    mbedtls
     python3
     qt5.qtbase
     SDL2
