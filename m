From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.o2em: 0-unstable-2026-04-20 -> 0-unstable-2026-07-21
Date: Tue, 21 Jul 2026 17:36:51 +0000
Message-ID: <544292.patch.717a3614c1b8@nixpkgs.nixlore.dev>
In-Reply-To: <544292@nixpkgs.nixlore.dev>
References: <544292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544292/commits/717a3614c1b8c37a11a04a76e166829f826b2d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/o2em.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/o2em.nix b/pkgs/applications/emulators/libretro/cores/o2em.nix
index 1b5d66d9b473..81ea3edc6e5c 100644
--- a/pkgs/applications/emulators/libretro/cores/o2em.nix
+++ b/pkgs/applications/emulators/libretro/cores/o2em.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "o2em";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-o2em";
-    rev = "e03d3be88f79fe940b933e53f1515d97313f6c59";
-    hash = "sha256-OSW81RXyXbv4s6hGDdQwE0FEk6xeeA0SM3d47M+mQVw=";
+    rev = "69bc3429c878929463a7d6fa7630b596dcbcb372";
+    hash = "sha256-heIFcimiy2QE7Ijo6I1RGw0zPQkJSGmlAD5XLQxghU0=";
   };
 
   makefile = "Makefile";
