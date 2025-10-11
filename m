From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openrgb: bump mbedtls
Date: Sat, 11 Oct 2025 10:41:17 +0000
Message-ID: <450962.patch.3362e3c6d77c@nixpkgs.nixlore.dev>
In-Reply-To: <450962@nixpkgs.nixlore.dev>
References: <450962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450962/commits/3362e3c6d77c6e2e0b6859bf490b2e3467aca342
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrgb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 48bacfdf5f7f..ca7a1e2afc0d 100644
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
