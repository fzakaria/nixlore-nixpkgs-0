From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tengine: migrate to pcre2
Date: Wed, 17 Jun 2026 09:35:21 +0000
Message-ID: <532597.patch.c5aace495d83@nixpkgs.nixlore.dev>
In-Reply-To: <532597@nixpkgs.nixlore.dev>
References: <532597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532597/commits/c5aace495d83daf19964b6e340aa988beeb05d28
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/servers/http/tengine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
index 7ccd89fef7e0..615404118e76 100644
--- a/pkgs/servers/http/tengine/default.nix
+++ b/pkgs/servers/http/tengine/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   openssl,
   zlib,
-  pcre,
+  pcre2,
   libxcrypt,
   libxml2,
   libxslt,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     openssl
     zlib
-    pcre
+    pcre2
     libxcrypt
     libxml2
     libxslt
