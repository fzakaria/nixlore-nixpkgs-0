From: "Topi" <17724308+prTopi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mympd: update lua to 5.4
Date: Wed, 30 Sep 2026 17:13:13 +0000
Message-ID: <568737.patch.524bce1a49c8@nixpkgs.nixlore.dev>
In-Reply-To: <568737@nixpkgs.nixlore.dev>
References: <568737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568737/commits/524bce1a49c8b2457b2bbc1f6d239675ba6e54fc
X-GitHub-Login: prTopi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mympd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
index 1b0a9fa7aef3..e9219647e5ed 100644
--- a/pkgs/by-name/my/mympd/package.nix
+++ b/pkgs/by-name/my/mympd/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libmpdclient,
   openssl,
-  lua5_3,
+  lua5_4,
   libid3tag,
   flac,
   pcre2,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     gzip
     perl
     jq
-    lua5_3 # luac is needed for cross builds
+    lua5_4 # luac is needed for cross builds
   ];
   preConfigure = ''
     env MYMPD_BUILDDIR=$PWD/build ./build.sh createassets
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libmpdclient
     openssl
-    lua5_3
+    lua5_4
     libid3tag
     flac
     pcre2
