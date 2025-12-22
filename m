From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.yabause: 0-unstable-2024-10-21 -> 0-unstable-2025-12-20
Date: Mon, 22 Dec 2025 22:37:45 +0000
Message-ID: <473431.patch.6a5b7a947db1@nixpkgs.nixlore.dev>
In-Reply-To: <473431@nixpkgs.nixlore.dev>
References: <473431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473431/commits/6a5b7a947db120e923d3d5fd55fb4f68dd48aef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/yabause.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/yabause.nix b/pkgs/applications/emulators/libretro/cores/yabause.nix
index a825ad01c7ce..7b6539f8e470 100644
--- a/pkgs/applications/emulators/libretro/cores/yabause.nix
+++ b/pkgs/applications/emulators/libretro/cores/yabause.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "yabause";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2025-12-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "yabause";
-    rev = "c35712c5ed33e18d77097f2059a036e19d1d66f2";
-    hash = "sha256-4/gxWNPkGKBf4ti7ZF4GXgng6ZPyM9prrvK0S5tZ6V8=";
+    rev = "65af22e96beb6d9b0b9a50a81a39c86a6d604c1c";
+    hash = "sha256-LafC48f1m6pRWhXmfN+D+5r9qCNm1v9uLJVq5Wa5naE=";
   };
 
   makefile = "Makefile";
