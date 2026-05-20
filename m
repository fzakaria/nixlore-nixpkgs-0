From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caesura: use 'sox_ng'
Date: Wed, 20 May 2026 12:51:32 +0000
Message-ID: <522224.patch.0a4e26fbd548@nixpkgs.nixlore.dev>
In-Reply-To: <522224@nixpkgs.nixlore.dev>
References: <522224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522224/commits/0a4e26fbd548b776f058cbe5e75c2da5173a9acc
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what is recommended by upstream.
---
 pkgs/by-name/ca/caesura/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
index 3a1b5134ce1d..d78a643d4778 100644
--- a/pkgs/by-name/ca/caesura/package.nix
+++ b/pkgs/by-name/ca/caesura/package.nix
@@ -5,13 +5,13 @@
   flac,
   lame,
   makeBinaryWrapper,
-  sox,
+  sox_ng,
 }:
 let
   runtimeDeps = [
     flac
     lame
-    sox
+    sox_ng
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
