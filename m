From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdxgen: remove unnecessasry xcbuild
Date: Tue, 24 Mar 2026 09:52:51 +0000
Message-ID: <502986.patch.12a6b3626112@nixpkgs.nixlore.dev>
In-Reply-To: <502986@nixpkgs.nixlore.dev>
References: <502986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502986/commits/12a6b362611290f616bd4f0a94456d343f984ab0
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdxgen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 9119e668d10d..d7f4a98c38ff 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -10,7 +10,6 @@
   pnpmConfigHook,
   python3,
   stdenv,
-  xcbuild,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
@@ -32,7 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3 # required for sqlite3 bindings
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin [
-    xcbuild
     cctools.libtool
   ];
 
