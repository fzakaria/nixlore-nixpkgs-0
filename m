From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libnl-tiny: drop unused build input
Date: Sat, 30 Aug 2025 02:19:03 +0000
Message-ID: <438485.patch.0f869a64c4a2@nixpkgs.nixlore.dev>
In-Reply-To: <438485@nixpkgs.nixlore.dev>
References: <438485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438485/commits/0f869a64c4a259edd3c9be0cb75df5aaba479fa5
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnl-tiny/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libnl-tiny/package.nix b/pkgs/by-name/li/libnl-tiny/package.nix
index 8310d4d75672..f0fefcc64767 100644
--- a/pkgs/by-name/li/libnl-tiny/package.nix
+++ b/pkgs/by-name/li/libnl-tiny/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchgit,
   cmake,
-  pkg-config,
 }:
 
 stdenv.mkDerivation {
@@ -18,7 +17,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     cmake
-    pkg-config
   ];
 
   preConfigure = ''
