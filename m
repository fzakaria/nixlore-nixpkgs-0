From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/51] opendht: remove explicit nettle dependency
Date: Mon, 07 Dec 2026 22:57:50 +0000
Message-ID: <598990.patch.1152d478d520@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/1152d478d52042a2701607ac1f09e10de79f7d97
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendht/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
index 3b7072ef5167..0c703e54fa2c 100644
--- a/pkgs/by-name/op/opendht/package.nix
+++ b/pkgs/by-name/op/opendht/package.nix
@@ -5,7 +5,6 @@
   cmake,
   pkg-config,
   asio,
-  nettle,
   gnutls,
   msgpack-cxx,
   readline,
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     asio
     fmt
-    nettle
     gnutls
     msgpack-cxx
     readline
