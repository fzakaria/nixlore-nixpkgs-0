From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openrgb: bump mbedtls
Date: Sun, 09 Nov 2025 21:44:15 +0000
Message-ID: <460167.patch.0eed1744e25e@nixpkgs.nixlore.dev>
In-Reply-To: <460167@nixpkgs.nixlore.dev>
References: <460167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460167/commits/0eed1744e25eb10719156b880cd26b071b9d30bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3362e3c6d77c6e2e0b6859bf490b2e3467aca342)
---
 pkgs/by-name/op/openrgb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 3a2c3af6bf6a..3b6cc068e596 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -7,7 +7,7 @@
   hidapi,
   pkg-config,
   coreutils,
-  mbedtls_2,
+  mbedtls,
   symlinkJoin,
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     libusb1
     hidapi
-    mbedtls_2
+    mbedtls
   ]
   ++ (with libsForQt5; [
     qtbase
