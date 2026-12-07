From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/51] gpclient: remove unused nettle dependency
Date: Mon, 07 Dec 2026 22:57:51 +0000
Message-ID: <598990.patch.999fb6e76390@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/999fb6e76390dfb4687e15e6b318099ebc3495eb
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpclient/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index f4792effbeba..394aea30b66f 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -24,7 +24,7 @@
   lz4,
   makeBinaryWrapper,
   net-tools,
-  nettle,
+  nettle_4,
   nix-update-script,
   openresolv,
   openssl,
@@ -109,7 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # used for vendored openconnect
     libxml2
     lz4
-    nettle
+    nettle_4
     openssl
     p11-kit
     zlib
