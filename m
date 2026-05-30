From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] transmission_4: drop unused pcre dependency
Date: Sat, 30 May 2026 12:47:51 +0000
Message-ID: <525948.patch.ffa172d31eae@nixpkgs.nixlore.dev>
In-Reply-To: <525948@nixpkgs.nixlore.dev>
References: <525948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525948/commits/ffa172d31eae02d9396fae6abbcad76cf0d5507f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index a42e2ad6eeaf..b41a170aee6e 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -11,7 +11,6 @@
   inotify-tools,
   systemd,
   zlib,
-  pcre,
   rapidjson,
   small,
   libb64,
@@ -24,7 +23,6 @@
   miniupnpc,
   dht,
   libnatpmp,
-  libiconv,
   # Build options
   enableGTK3 ? false,
   gtkmm3,
@@ -54,7 +52,6 @@ let
       libpsl
       miniupnpc
       openssl
-      pcre
       zlib
     ]
     ++ optionals enableSystemd [ systemd ]
@@ -136,7 +133,6 @@ stdenv.mkDerivation (finalAttrs: {
     libutp
     miniupnpc
     openssl
-    pcre
     rapidjson
     small
     utf8cpp
