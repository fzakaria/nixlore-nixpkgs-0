From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.meteor: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Wed, 22 Apr 2026 20:48:32 +0000
Message-ID: <512524.patch.a93139b84f94@nixpkgs.nixlore.dev>
In-Reply-To: <512524@nixpkgs.nixlore.dev>
References: <512524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512524/commits/a93139b84f94798a151a0be7b4bda92c2bf45680
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/meteor.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/meteor.nix b/pkgs/applications/emulators/libretro/cores/meteor.nix
index 8dfadaf04525..29779b33bfaf 100644
--- a/pkgs/applications/emulators/libretro/cores/meteor.nix
+++ b/pkgs/applications/emulators/libretro/cores/meteor.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "meteor";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "meteor-libretro";
-    rev = "13ac21ccdb81c8a99fddebf5b29482f19194ec88";
-    hash = "sha256-AUn8gTtlFaosKTlcmJCmwdDeEvXwRjkkvht+JXkM36U=";
+    rev = "77658235b09979850bb9f89298cfc6c6504f0e14";
+    hash = "sha256-l/m8HmKnOt/zJ8V+IBqKYc2UZaRBQiaqkpzUPZnKOd0=";
   };
 
   makefile = "Makefile";
