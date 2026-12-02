From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delfin: switch dependency on mpv to mpv-unwrapped
Date: Wed, 02 Dec 2026 18:43:49 +0000
Message-ID: <596752.patch.4321aec0f074@nixpkgs.nixlore.dev>
In-Reply-To: <596752@nixpkgs.nixlore.dev>
References: <596752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596752/commits/4321aec0f0742731b6fd7c8108e77d4e4ebc8211
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/de/delfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/delfin/package.nix b/pkgs/by-name/de/delfin/package.nix
index c4e32fa7d3a0..c7ae82bb8a86 100644
--- a/pkgs/by-name/de/delfin/package.nix
+++ b/pkgs/by-name/de/delfin/package.nix
@@ -11,7 +11,7 @@
   libepoxy,
   libglvnd,
   meson,
-  mpv,
+  mpv-unwrapped,
   ninja,
   openssl,
   pkg-config,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libadwaita
     libglvnd
     libepoxy
-    mpv
+    mpv-unwrapped
     openssl
   ];
 
