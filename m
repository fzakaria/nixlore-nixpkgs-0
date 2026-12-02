From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluebubbles: switch dependency on mpv to mpv-unwrapped
Date: Wed, 02 Dec 2026 18:51:06 +0000
Message-ID: <596758.patch.ff048047c754@nixpkgs.nixlore.dev>
In-Reply-To: <596758@nixpkgs.nixlore.dev>
References: <596758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596758/commits/ff048047c7545c5d2f7b2f22373b1ee3c90d14c9
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/bl/bluebubbles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index 090c55cf9f7f..2fa50a98f0b0 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -9,7 +9,7 @@
   webkitgtk_4_1,
   libayatana-appindicator,
   jdk,
-  mpv,
+  mpv-unwrapped,
 }:
 
 let
@@ -64,7 +64,7 @@ flutter344.buildFlutterApplication (finalAttrs: {
     webkitgtk_4_1
     libayatana-appindicator
     jdk
-    mpv
+    mpv-unwrapped
   ];
 
   # distributed in release tarballs under `data/flutter_assets/.env`, necessary for build and runtime
