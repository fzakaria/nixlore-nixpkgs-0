From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celluloid: use mpv-unwrapped
Date: Wed, 19 Nov 2025 12:06:52 +0000
Message-ID: <463164.patch.4e7ef1987396@nixpkgs.nixlore.dev>
In-Reply-To: <463164@nixpkgs.nixlore.dev>
References: <463164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463164/commits/4e7ef19873964809756281855b4a6a4a53458e1c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now pulls in a binaryNativeCode dep librusty_v8
---
 pkgs/by-name/ce/celluloid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/celluloid/package.nix b/pkgs/by-name/ce/celluloid/package.nix
index 057e6ceb2c57..6d2cfc7b4274 100644
--- a/pkgs/by-name/ce/celluloid/package.nix
+++ b/pkgs/by-name/ce/celluloid/package.nix
@@ -10,7 +10,7 @@
   libepoxy,
   libadwaita,
   meson,
-  mpv,
+  mpv-unwrapped,
   ninja,
   nix-update-script,
   pkg-config,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libadwaita
     libepoxy
-    mpv
+    mpv-unwrapped
   ];
 
   postPatch = ''
