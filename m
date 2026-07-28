From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.meteor: 0-unstable-2026-04-20 -> 0-unstable-2026-07-22
Date: Tue, 28 Jul 2026 12:06:25 +0000
Message-ID: <546648.patch.54f9709fb0b8@nixpkgs.nixlore.dev>
In-Reply-To: <546648@nixpkgs.nixlore.dev>
References: <546648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546648/commits/54f9709fb0b8827aa358cf9a66024316b2bfaf77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/meteor.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/meteor.nix b/pkgs/applications/emulators/libretro/cores/meteor.nix
index 29779b33bfaf..0333afa5a061 100644
--- a/pkgs/applications/emulators/libretro/cores/meteor.nix
+++ b/pkgs/applications/emulators/libretro/cores/meteor.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "meteor";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "meteor-libretro";
-    rev = "77658235b09979850bb9f89298cfc6c6504f0e14";
-    hash = "sha256-l/m8HmKnOt/zJ8V+IBqKYc2UZaRBQiaqkpzUPZnKOd0=";
+    rev = "94226aded4afbcd3bd1bad69277db7a2fae64a4a";
+    hash = "sha256-OpAq3Yjzm3qtj+P71Kx36980PTx01lloNEq0CXbJeIc=";
   };
 
   makefile = "Makefile";
