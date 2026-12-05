From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mbedtls: 3.6.7 -> 3.6.8
Date: Sat, 05 Dec 2026 20:20:55 +0000
Message-ID: <598090.patch.1a8daebc03d5@nixpkgs.nixlore.dev>
In-Reply-To: <598090@nixpkgs.nixlore.dev>
References: <598090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598090/commits/1a8daebc03d559e22ca03f114015e2038dc8ea19
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mb/mbedtls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbedtls/package.nix b/pkgs/by-name/mb/mbedtls/package.nix
index bbf792d60a32..c32717a71cea 100644
--- a/pkgs/by-name/mb/mbedtls/package.nix
+++ b/pkgs/by-name/mb/mbedtls/package.nix
@@ -6,8 +6,8 @@
 }:
 
 callPackage ./generic.nix {
-  version = "3.6.7";
-  hash = "sha256-t1ZPeFA3ftKaEIaXQ7RXZEsiOAYK4KSSm55SFr9g17A=";
+  version = "3.6.8";
+  hash = "sha256-hbwD8EaAwsV8AyhmCKqR5IyPNt9daqAl+f0thD+63nY=";
 
   patches = [
     # Fixes the build with GCC 14 on aarch64.
