From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox-pure: 0-unstable-2026-01-20 -> 0-unstable-2026-01-25
Date: Wed, 28 Jan 2026 07:20:43 +0000
Message-ID: <484642.patch.35d2939a6221@nixpkgs.nixlore.dev>
In-Reply-To: <484642@nixpkgs.nixlore.dev>
References: <484642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484642/commits/35d2939a62217757df95b074f6edf7da4d9968c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/dosbox-pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix b/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix
index 74248a1b7d40..469dabe79cc8 100644
--- a/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix
+++ b/pkgs/applications/emulators/libretro/cores/dosbox-pure.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-01-20";
+  version = "0-unstable-2026-01-25";
 
   src = fetchFromGitHub {
     owner = "schellingb";
     repo = "dosbox-pure";
-    rev = "c69ecd250eb76cdceae1dbb962116f706e4fa661";
-    hash = "sha256-cCUHTaHDNn7k5mK589RoNXiPgFvEBCxCSyp+8azUtpg=";
+    rev = "38c84798aac5239a06d75e85469225a2ad9c4707";
+    hash = "sha256-3N2/v9yv44GdSEoPjC2yne43f4WqLTlWr8dYRrb+GxY=";
   };
 
   hardeningDisable = [ "format" ];
