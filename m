From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: remove `nghttp3` and `ngtcp2` from requisites
Date: Thu, 15 Oct 2026 10:13:02 +0000
Message-ID: <574405.patch.d83dcc115108@nixpkgs.nixlore.dev>
In-Reply-To: <574405@nixpkgs.nixlore.dev>
References: <574405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574405/commits/d83dcc115108116ee68d257ba47bcca8e4e9278a
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are only used when QUIC support is enabled, but it is disabled by
default and we are not enabling it.
---
 pkgs/development/web/nodejs/nodejs.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index d0d7b0f4e500..ed7609db9c62 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -19,8 +19,6 @@
   merve,
   nbytes,
   nghttp2,
-  nghttp3,
-  ngtcp2,
   openssl,
   simdjson,
   simdutf,
@@ -138,8 +136,6 @@ let
       brotli
       libuv
       nghttp2
-      nghttp3
-      ngtcp2
       openssl
       uvwasi
       zlib
