From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmicrohttpd: 1.0.10 -> 1.0.11
Date: Mon, 23 Nov 2026 04:59:14 +0000
Message-ID: <591964.patch.7fb9965e60d0@nixpkgs.nixlore.dev>
In-Reply-To: <591964@nixpkgs.nixlore.dev>
References: <591964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591964/commits/7fb9965e60d0aa9a55d011f651a7a12a3e51983f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.gnunet.org/gnunet/libmicrohttpd/file/ChangeLog.html
---
 pkgs/development/libraries/libmicrohttpd/1.0.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libmicrohttpd/1.0.nix b/pkgs/development/libraries/libmicrohttpd/1.0.nix
index cf9879dccee9..56e90f74de60 100644
--- a/pkgs/development/libraries/libmicrohttpd/1.0.nix
+++ b/pkgs/development/libraries/libmicrohttpd/1.0.nix
@@ -1,10 +1,14 @@
 { callPackage, fetchurl }:
 
 callPackage ./generic.nix rec {
-  version = "1.0.10";
+  version = "1.0.11";
 
   src = fetchurl {
     url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
-    hash = "sha256-BL/o73XbfWKaM952dZl2XOytxWJ0o5gi1dCBAw1XdoU=";
+    hash = "sha256-8iegRLdWiORJtY3e3wWCJVzFYomf9p8XOo73ZDl0S04=";
+  };
+
+  meta = {
+    changelog = "https://git.gnunet.org/gnunet/libmicrohttpd/file/ChangeLog.html";
   };
 }
