From: "Gabriel Volpe" <volpegabriel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juno-theme: drop gtk-engine-murrine
Date: Wed, 22 Jul 2026 20:06:28 +0000
Message-ID: <544668.patch.10d5cd9553f6@nixpkgs.nixlore.dev>
In-Reply-To: <544668@nixpkgs.nixlore.dev>
References: <544668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544668/commits/10d5cd9553f644e5d08ac3681601ae4a42663003
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/juno-theme/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ju/juno-theme/package.nix b/pkgs/by-name/ju/juno-theme/package.nix
index b78d310c72b0..026ca9816fc3 100644
--- a/pkgs/by-name/ju/juno-theme/package.nix
+++ b/pkgs/by-name/ju/juno-theme/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  gtk-engine-murrine,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,8 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/themes
