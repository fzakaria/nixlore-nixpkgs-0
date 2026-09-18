From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxml2: remove outdated moveToOutput
Date: Fri, 18 Sep 2026 12:30:23 +0000
Message-ID: <564572.patch.308fa25ee46d@nixpkgs.nixlore.dev>
In-Reply-To: <564572@nixpkgs.nixlore.dev>
References: <564572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564572/commits/308fa25ee46d3f7160041614c7d6d25a02427778
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file was removed in libxml2 2.10.0
---
 pkgs/development/libraries/libxml2/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index ff34192cfb6b..ceee6f3c5a26 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -127,7 +127,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   postFixup = ''
     moveToOutput bin/xml2-config "$dev"
-    moveToOutput lib/xml2Conf.sh "$dev"
   ''
   + lib.optionalString (enableStatic && enableShared) ''
     moveToOutput lib/libxml2.a "$static"
