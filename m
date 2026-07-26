From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes-mercury: 0-unstable-2026-04-20 -> 0-unstable-2026-07-26
Date: Sun, 26 Jul 2026 22:11:07 +0000
Message-ID: <546094.patch.ba294b11f6c7@nixpkgs.nixlore.dev>
In-Reply-To: <546094@nixpkgs.nixlore.dev>
References: <546094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546094/commits/ba294b11f6c7db1733db52710c94ec017e6cc31c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/libretro/cores/bsnes-mercury.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/bsnes-mercury.nix b/pkgs/applications/emulators/libretro/cores/bsnes-mercury.nix
index 2c57a7de7d07..4b942a59b238 100644
--- a/pkgs/applications/emulators/libretro/cores/bsnes-mercury.nix
+++ b/pkgs/applications/emulators/libretro/cores/bsnes-mercury.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "bsnes-mercury-${withProfile}";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-mercury";
-    rev = "ac0b6b1fe5cb9448492f4c6b3d815205eefbd142";
-    hash = "sha256-DLT7Do3FWL6N63tSxeVqFW82GiCkpG5kOs82nsjCtPw=";
+    rev = "d83bf7ab607e09131731b3a81825f986f91c1f84";
+    hash = "sha256-VIjB3h8BKlq7Xx3xchgoKp1UxGuVXk7Ylix+hfiRR7A=";
   };
 
   makefile = "Makefile";
