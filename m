From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bleur: use system zstd
Date: Sun, 08 Nov 2026 09:32:26 +0000
Message-ID: <584879.patch.52f05fa61448@nixpkgs.nixlore.dev>
In-Reply-To: <584879@nixpkgs.nixlore.dev>
References: <584879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584879/commits/52f05fa61448580ad8da8bfbae980e7e3396309a
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #570944.

ZHF: #584347
---
 pkgs/by-name/bl/bleur/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
index ecf749b63e5b..6c29d93eb715 100644
--- a/pkgs/by-name/bl/bleur/package.nix
+++ b/pkgs/by-name/bl/bleur/package.nix
@@ -2,6 +2,7 @@
   lib,
   pkg-config,
   openssl,
+  zstd,
   rustPlatform,
   fetchFromCodeberg,
   libgit2,
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     libgit2
+    zstd
   ];
 
   meta = {
