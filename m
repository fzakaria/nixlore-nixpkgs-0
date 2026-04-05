From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gw: 0-unstable-2024-10-21 -> 0-unstable-2026-03-31
Date: Sun, 05 Apr 2026 06:36:46 +0000
Message-ID: <506880.patch.17ce83bbe6d6@nixpkgs.nixlore.dev>
In-Reply-To: <506880@nixpkgs.nixlore.dev>
References: <506880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506880/commits/17ce83bbe6d6278697791c77ccbbf4b2a64db8a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/gw.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/gw.nix b/pkgs/applications/emulators/libretro/cores/gw.nix
index 274bb2dfced4..1dcb580827a9 100644
--- a/pkgs/applications/emulators/libretro/cores/gw.nix
+++ b/pkgs/applications/emulators/libretro/cores/gw.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gw";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gw-libretro";
-    rev = "435e5cfd4bf6aea03a84259e9b8dba3daf3ff5bd";
-    hash = "sha256-csaOqrZMSk9xZUlGAKgypV38q9XE7K6hLLdBC10g9Ao=";
+    rev = "f8750d0f37db5f1f779437710f2653e8b1651ded";
+    hash = "sha256-nhCklogKXqjIsRFFKPk6SoIA+K7oCl+15dWdtvvcznE=";
   };
 
   makefile = "Makefile";
