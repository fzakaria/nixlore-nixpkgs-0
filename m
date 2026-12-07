From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] pihole-ftl: nettle -> nettle_4
Date: Mon, 07 Dec 2026 22:58:08 +0000
Message-ID: <598990.patch.f0338a560ff0@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/f0338a560ff0040244af3fda1e6ddb3602c35c3a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207225808.3WsiBNVSG8BcAiGWZOwJuh4HR71lV1JXOSSAb4V_bOA@z>

---
 pkgs/by-name/pi/pihole-ftl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
index d3b0fc79db1c..6f5dea48ef36 100644
--- a/pkgs/by-name/pi/pihole-ftl/package.nix
+++ b/pkgs/by-name/pi/pihole-ftl/package.nix
@@ -7,7 +7,7 @@
   libunistring,
   mbedtls_4,
   ncurses,
-  nettle,
+  nettle_4,
   nix-update-script,
   nixosTests,
   readline,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libunistring
     mbedtls_4
     ncurses
-    nettle
+    nettle_4
     readline
   ];
 
