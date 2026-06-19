From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcon: migrate to pcre2
Date: Fri, 19 Jun 2026 11:53:42 +0000
Message-ID: <533273.patch.4cae7ba06677@nixpkgs.nixlore.dev>
In-Reply-To: <533273@nixpkgs.nixlore.dev>
References: <533273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533273/commits/4cae7ba06677f1587c6f4389e7bd0445e9785b7c
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/by-name/rc/rcon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rcon/package.nix b/pkgs/by-name/rc/rcon/package.nix
index 2ac7ad475d0d..7b747a024ff4 100644
--- a/pkgs/by-name/rc/rcon/package.nix
+++ b/pkgs/by-name/rc/rcon/package.nix
@@ -7,7 +7,7 @@
   glib,
   libbsd,
   check,
-  pcre,
+  pcre2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libbsd
     check
-    pcre
+    pcre2
   ];
 
   postPatch = ''
