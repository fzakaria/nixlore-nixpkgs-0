From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2025-08-17 -> 0-unstable-2026-07-21
Date: Tue, 14 Jul 2026 21:00:16 +0000
Message-ID: <541944.patch.9581b8afbcec@nixpkgs.nixlore.dev>
In-Reply-To: <541944@nixpkgs.nixlore.dev>
References: <541944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541944/commits/9581b8afbcecdaa53649896cb65a4a42abf041d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/citra.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index 8b076fa54829..ec8377aa5112 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2025-08-17";
+  version = "0-unstable-2026-07-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "5263fae3344e5e9af43036e0e38bec2d10fb2407";
-    hash = "sha256-66kbE1taODjxXDhO3uV5R212nikyXfHwCHC/zamZuL0=";
+    rev = "e3e057f166f498ebd9997985ab9179a2cde4fc01";
+    hash = "sha256-9Fxftxbph1RynBa29MSgyqh+kom6cZLaXQ3lta0WReQ=";
     fetchSubmodules = true;
   };
 
