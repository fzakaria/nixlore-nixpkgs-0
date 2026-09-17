From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] libxml2: remove outdated moveToOutput
Date: Thu, 17 Sep 2026 10:09:09 +0000
Message-ID: <564161.patch.5c686847e734@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/5c686847e7345a839e5d50ef34c517575d81ffb0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file was removed in libxml2 2.10.0
---
 pkgs/development/libraries/libxml2/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 6fbae9218df3..8fba99a49a1d 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -122,7 +122,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   postFixup = ''
     moveToOutput bin/xml2-config "$dev"
-    moveToOutput lib/xml2Conf.sh "$dev"
   ''
   + lib.optionalString (enableStatic && enableShared) ''
     moveToOutput lib/libxml2.a "$static"
