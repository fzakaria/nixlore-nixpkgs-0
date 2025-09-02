From: "Bang Lee" <qusicx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: add sdl3 client
Date: Tue, 02 Sep 2025 18:53:35 +0000
Message-ID: <439680.patch.4c35e1953619@nixpkgs.nixlore.dev>
In-Reply-To: <439680@nixpkgs.nixlore.dev>
References: <439680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439680/commits/4c35e1953619fec810cd980f03115029bd1120ce
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freerdp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index cf914d822b30..061ca4a5aa37 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -46,6 +46,9 @@
   SDL2,
   SDL2_ttf,
   SDL2_image,
+  sdl3,
+  sdl3-ttf,
+  sdl3-image,
   systemd,
   libjpeg_turbo,
   libkrb5,
@@ -137,6 +140,9 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_ttf
     SDL2_image
+    sdl3
+    sdl3-ttf
+    sdl3-image
     uriparser
     zlib
   ]
