From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imapfilter: upgrade lua version
Date: Mon, 05 Oct 2026 13:53:11 +0000
Message-ID: <570522.patch.5b1e3ca9c5ba@nixpkgs.nixlore.dev>
In-Reply-To: <570522@nixpkgs.nixlore.dev>
References: <570522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570522/commits/5b1e3ca9c5bab517bb481926a373a36ef8b6e3ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapfilter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imapfilter/package.nix b/pkgs/by-name/im/imapfilter/package.nix
index cbe340c0d1de..75cbc58e468d 100644
--- a/pkgs/by-name/im/imapfilter/package.nix
+++ b/pkgs/by-name/im/imapfilter/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   openssl,
-  lua,
+  lua5_5,
   pcre2,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
     pcre2
-    lua
+    lua5_5
   ];
 
   meta = {
