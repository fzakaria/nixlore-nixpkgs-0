From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: 9.20.30 -> 9.20.31
Date: Wed, 18 Nov 2026 14:02:18 +0000
Message-ID: <589925.patch.a39710d5eb15@nixpkgs.nixlore.dev>
In-Reply-To: <589925@nixpkgs.nixlore.dev>
References: <589925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589925/commits/a39710d5eb15412d392bdd3776003b2ff564e945
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c23c5591de0829becff951b7d110627da6a90fc8)
---
 pkgs/by-name/bi/bind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bind/package.nix b/pkgs/by-name/bi/bind/package.nix
index ba4c793ea44e..a4bb9bbb0a50 100644
--- a/pkgs/by-name/bi/bind/package.nix
+++ b/pkgs/by-name/bi/bind/package.nix
@@ -29,11 +29,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bind";
-  version = "9.20.30";
+  version = "9.20.31";
 
   src = fetchurl {
     url = "https://downloads.isc.org/isc/bind9/${finalAttrs.version}/bind-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nhRDpApyowJyy8MZbQIKay4mk3ERyD5Z4QHoLh47T+8=";
+    hash = "sha256-m/7NUD7HkgnTIQU2iceU2p+Nupk6JOnNa9eqh830Ei8=";
   };
 
   outputs = [
