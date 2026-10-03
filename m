From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dsda-doom: refactor
Date: Sat, 03 Oct 2026 17:43:40 +0000
Message-ID: <569905.patch.ce072316a8f7@nixpkgs.nixlore.dev>
In-Reply-To: <569905@nixpkgs.nixlore.dev>
References: <569905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569905/commits/ce072316a8f79f9e913f68eaae8bb7ab4345fe27
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-doom/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
index 3cddf290a02b..7f5ac05ca60d 100644
--- a/pkgs/by-name/ds/dsda-doom/package.nix
+++ b/pkgs/by-name/ds/dsda-doom/package.nix
@@ -2,19 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  alsa-lib,
   cmake,
-  SDL2,
-  SDL2_mixer,
-  SDL2_image,
   fluidsynth,
-  portmidi,
-  libxmp,
+  libGLU,
+  libmad,
   libsndfile,
   libvorbis,
-  libmad,
-  libGLU,
+  libxmp,
   libzip,
-  alsa-lib,
+  portmidi,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
   nix-update-script,
 }:
 
