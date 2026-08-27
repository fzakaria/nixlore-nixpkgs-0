From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiled: add qaseprite plugin
Date: Thu, 27 Aug 2026 02:14:49 +0000
Message-ID: <556893.patch.d36461d5ea13@nixpkgs.nixlore.dev>
In-Reply-To: <556893@nixpkgs.nixlore.dev>
References: <556893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556893/commits/d36461d5ea13625d4026608087ebaeefafe20444
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiled/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tiled/package.nix b/pkgs/by-name/ti/tiled/package.nix
index 2eb9fd58db59..61b832216370 100644
--- a/pkgs/by-name/ti/tiled/package.nix
+++ b/pkgs/by-name/ti/tiled/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
+  qaseprite,
   qbs,
   libsForQt5,
   zlib,
@@ -12,6 +13,7 @@
 
 let
   qtEnv = libsForQt5.env "tiled-qt-env" [
+    qaseprite
     libsForQt5.qtbase
     libsForQt5.qtdeclarative
     libsForQt5.qtsvg
