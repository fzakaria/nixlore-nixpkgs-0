From: "Mitchell Skaggs" <skaggsm333@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: use system aws-lc
Date: Sat, 07 Nov 2026 23:09:28 +0000
Message-ID: <584735.patch.a8a0d9e4d2dd@nixpkgs.nixlore.dev>
In-Reply-To: <584735@nixpkgs.nixlore.dev>
References: <584735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584735/commits/a8a0d9e4d2dd478cfd4648241c7f8e1ed55e0ffa
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `newsflash` after https://github.com/NixOS/nixpkgs/pull/581545
---
 pkgs/by-name/ne/newsflash/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index 6b8f0460e2db..3f733b7040b6 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -20,6 +20,7 @@
   libglycin,
   libxml2,
   openssl,
+  aws-lc,
   sqlite,
   webkitgtk_6_0,
   glib-networking,
@@ -79,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglycin
     libxml2
     openssl
+    aws-lc
     sqlite
     webkitgtk_6_0
 
