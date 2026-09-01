From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] imgbrd-grabber: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:19 +0000
Message-ID: <558890.patch.71431b4e9ba8@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/71431b4e9ba8ae073807faacbcd7262071ade3b8
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgbrd-grabber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
index c14517acb473..bdd4e49dd207 100644
--- a/pkgs/by-name/im/imgbrd-grabber/package.nix
+++ b/pkgs/by-name/im/imgbrd-grabber/package.nix
@@ -9,7 +9,7 @@
   libpulseaudio,
   openssl,
   rsync,
-  typescript,
+  typescript_5,
   qt6,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ [
       openssl
       libpulseaudio
-      typescript
+      typescript_5
       nodejs
     ];
 
