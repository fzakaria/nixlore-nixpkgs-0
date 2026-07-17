From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbedtls: 3.6.6 -> 3.6.7
Date: Fri, 17 Jul 2026 12:20:09 +0000
Message-ID: <542929.patch.007ea29d17cd@nixpkgs.nixlore.dev>
In-Reply-To: <542929@nixpkgs.nixlore.dev>
References: <542929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542929/commits/007ea29d17cdd15d65c3641489c4992153e3eabc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbedtls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbedtls/package.nix b/pkgs/by-name/mb/mbedtls/package.nix
index 3bf8e310d0ba..bbf792d60a32 100644
--- a/pkgs/by-name/mb/mbedtls/package.nix
+++ b/pkgs/by-name/mb/mbedtls/package.nix
@@ -6,8 +6,8 @@
 }:
 
 callPackage ./generic.nix {
-  version = "3.6.6";
-  hash = "sha256-+PW41/c8M/Yz0EVWM4Gt4HTNBMUTU5MayaKVZ+upLIo=";
+  version = "3.6.7";
+  hash = "sha256-t1ZPeFA3ftKaEIaXQ7RXZEsiOAYK4KSSm55SFr9g17A=";
 
   patches = [
     # Fixes the build with GCC 14 on aarch64.
