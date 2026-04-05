From: "Ian Giestas Pauli" <iangiestas.pauli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortran-fpm: 0.11.0 -> 0.13.0
Date: Sun, 05 Apr 2026 00:54:27 +0000
Message-ID: <506818.patch.94a19cf77a52@nixpkgs.nixlore.dev>
In-Reply-To: <506818@nixpkgs.nixlore.dev>
References: <506818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506818/commits/94a19cf77a52a465097971d390ec1753fb5aae43
X-GitHub-Login: 14NGiestas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortran-fpm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fortran-fpm/package.nix b/pkgs/by-name/fo/fortran-fpm/package.nix
index 6f02474dbb84..6e4786cf20c4 100644
--- a/pkgs/by-name/fo/fortran-fpm/package.nix
+++ b/pkgs/by-name/fo/fortran-fpm/package.nix
@@ -10,11 +10,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "fortran-fpm";
 
-  version = "0.11.0";
+  version = "0.13.0";
 
   src = fetchurl {
     url = "https://github.com/fortran-lang/fpm/releases/download/v${finalAttrs.version}/fpm-${finalAttrs.version}.F90";
-    hash = "sha256-mIozF+4kSO5yB9CilBDwinnIa92sMxSyoXWAGpz1jSc=";
+    hash = "sha256-ABz/bPEUXyFbqgiIuieswGzqMKibedGovpfbP/+8jNI=";
   };
 
   dontUnpack = true;
