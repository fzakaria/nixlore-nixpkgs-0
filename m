From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbedtls: 3.6.3 -> 3.6.4
Date: Tue, 05 Aug 2025 15:11:42 +0000
Message-ID: <431199.patch.cdcc6a9885d5@nixpkgs.nixlore.dev>
In-Reply-To: <431199@nixpkgs.nixlore.dev>
References: <431199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431199/commits/cdcc6a9885d5c246ba069918fb53e5f96f79ede7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-3.6.4
(cherry picked from commit dde790c12c7a590c4eb11f4f2d8f6b363d133f97)
---
 pkgs/development/libraries/mbedtls/3.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/3.nix b/pkgs/development/libraries/mbedtls/3.nix
index e8c3908174ac..1713280f2123 100644
--- a/pkgs/development/libraries/mbedtls/3.nix
+++ b/pkgs/development/libraries/mbedtls/3.nix
@@ -1,17 +1,6 @@
 { callPackage, fetchurl }:
 
 callPackage ./generic.nix {
-  version = "3.6.3";
-  hash = "sha256-FJuezgVTxzLRz0Jzk2XnSnpO5sTc8q6QgzkCwlqQ+EU=";
-  patches = [
-    # Fixes the build with GCC 14.
-    #
-    # See:
-    # * <https://github.com/openwrt/openwrt/pull/15479>
-    # * <https://github.com/Mbed-TLS/mbedtls/issues/9003>
-    (fetchurl {
-      url = "https://raw.githubusercontent.com/openwrt/openwrt/52b6c9247997e51a97f13bb9e94749bc34e2d52e/package/libs/mbedtls/patches/100-fix-gcc14-build.patch";
-      hash = "sha256-20bxGoUHkrOEungN3SamYKNgj95pM8IjbisNRh68Wlw=";
-    })
-  ];
+  version = "3.6.4";
+  hash = "sha256-y5YqKtjW4IXyIZkoJvwCGC4scx0qdeV40rynHza4NUE=";
 }
