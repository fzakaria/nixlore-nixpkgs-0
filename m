From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ansifilter: remove unused lua & boost buildInputs
Date: Wed, 03 Dec 2025 09:50:05 +0000
Message-ID: <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
In-Reply-To: <467425@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425/commits/dde11588da01c05d08c3d751befce65a5c084f20
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansifilter/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
index 11a138863a79..4e8ad58e7b43 100644
--- a/pkgs/by-name/an/ansifilter/package.nix
+++ b/pkgs/by-name/an/ansifilter/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   fetchFromGitLab,
   pkg-config,
-  boost,
-  lua,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,10 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
   ];
-  buildInputs = [
-    boost
-    lua
-  ];
 
   postPatch = ''
     # avoid timestamp non-determinism with '-n'
