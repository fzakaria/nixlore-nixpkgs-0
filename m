From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sayonara: migrate to pcre2
Date: Wed, 17 Jun 2026 12:29:04 +0000
Message-ID: <532653.patch.6279c9ac09ab@nixpkgs.nixlore.dev>
In-Reply-To: <532653@nixpkgs.nixlore.dev>
References: <532653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532653/commits/6279c9ac09ab33f7d74a9c0749cf46f6fa3751b3
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/by-name/sa/sayonara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
index 87ba38c1cf00..7a0602750c2f 100644
--- a/pkgs/by-name/sa/sayonara/package.nix
+++ b/pkgs/by-name/sa/sayonara/package.nix
@@ -7,7 +7,7 @@
   lib,
   libpulseaudio,
   ninja,
-  pcre,
+  pcre2,
   pkg-config,
   taglib,
   zlib,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libpulseaudio
-    pcre
+    pcre2
     libsForQt5.qtbase
     taglib
     zlib
