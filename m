From: "Ian Giestas Pauli" <iangiestaspauli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update fortran-fpm version to 0.12.0
Date: Wed, 14 Jan 2026 01:42:32 +0000
Message-ID: <479904.patch.9daee72898f2@nixpkgs.nixlore.dev>
In-Reply-To: <479904@nixpkgs.nixlore.dev>
References: <479904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479904/commits/9daee72898f2fac7476e16634e1673e83a13bbdc
X-GitHub-Login: 14NGiestas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix hash convert --hash-algo sha256 --to sri 61567ac810d8ea8f8fc91fdb13700d34b91bf36e193b35d744fc6352d21146ad

sha256-YVZ6yBDY6o+PyR/bE3ANNLkb824ZOzXXRPxjUtIRRq0=
```
---
 pkgs/by-name/fo/fortran-fpm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fortran-fpm/package.nix b/pkgs/by-name/fo/fortran-fpm/package.nix
index 225684d8cd45..ce90defa6dc4 100644
--- a/pkgs/by-name/fo/fortran-fpm/package.nix
+++ b/pkgs/by-name/fo/fortran-fpm/package.nix
@@ -10,11 +10,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "fortran-fpm";
 
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchurl {
     url = "https://github.com/fortran-lang/fpm/releases/download/v${finalAttrs.version}/fpm-${finalAttrs.version}.F90";
-    hash = "sha256-mIozF+4kSO5yB9CilBDwinnIa92sMxSyoXWAGpz1jSc=";
+    hash = "sha256-YVZ6yBDY6o+PyR/bE3ANNLkb824ZOzXXRPxjUtIRRq0=";
   };
 
   dontUnpack = true;
