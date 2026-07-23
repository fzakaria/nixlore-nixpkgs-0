From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxray: remove unused PCRE dependency
Date: Thu, 23 Jul 2026 19:25:13 +0000
Message-ID: <544990.patch.4ac22e3e990d@nixpkgs.nixlore.dev>
In-Reply-To: <544990@nixpkgs.nixlore.dev>
References: <544990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544990/commits/4ac22e3e990d6e79a9359faf4dcce429472ffc88
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openxray/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openxray/package.nix b/pkgs/by-name/op/openxray/package.nix
index e8aac8d9b55a..2e25c5e3057d 100644
--- a/pkgs/by-name/op/openxray/package.nix
+++ b/pkgs/by-name/op/openxray/package.nix
@@ -12,7 +12,6 @@
   lzo,
   libjpeg,
   libogg,
-  pcre,
   makeWrapper,
 }:
 let
@@ -55,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     lzo
     libjpeg
     libogg
-    pcre
   ];
 
   cmakeFlags = [
