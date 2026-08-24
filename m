From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-supafaust: 0-unstable-2026-07-22 -> 0-unstable-2026-08-23
Date: Mon, 24 Aug 2026 13:44:43 +0000
Message-ID: <556072.patch.9af3bad01af1@nixpkgs.nixlore.dev>
In-Reply-To: <556072@nixpkgs.nixlore.dev>
References: <556072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556072/commits/9af3bad01af111e81eae7353f18c2080cc035fa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/beetle-supafaust.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix b/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix
index 836b2f1dca2c..0e713e6f46da 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-supafaust.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-supafaust";
-  version = "0-unstable-2026-07-22";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "supafaust";
-    rev = "d6187e5337e6c2646d003db3ab1936727ca75301";
-    hash = "sha256-r9sZGTpJo+jiEDZnzSgcwzBerI4BHL2p/WvJQpdW31g=";
+    rev = "642d1d1b6684aa7e306a02a89885f3f5456a5157";
+    hash = "sha256-malpQAapdRY/V4y2Csm36+Bo1WCRcAWnx4C4okC5S4k=";
   };
 
   makefile = "Makefile";
