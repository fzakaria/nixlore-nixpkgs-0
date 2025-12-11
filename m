From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vba-m: 0-unstable-2025-11-25 -> 0-unstable-2025-12-10
Date: Thu, 11 Dec 2025 09:59:12 +0000
Message-ID: <469850.patch.24a9e9bc7017@nixpkgs.nixlore.dev>
In-Reply-To: <469850@nixpkgs.nixlore.dev>
References: <469850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469850/commits/24a9e9bc70171a41f27e0fbfde64c3a5b7bd586b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/vba-m.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/vba-m.nix b/pkgs/applications/emulators/libretro/cores/vba-m.nix
index 6587893baed3..4653c11652ec 100644
--- a/pkgs/applications/emulators/libretro/cores/vba-m.nix
+++ b/pkgs/applications/emulators/libretro/cores/vba-m.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "vbam";
-  version = "0-unstable-2025-11-25";
+  version = "0-unstable-2025-12-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vbam-libretro";
-    rev = "c3db5dc221a3038ee54572047304963cbca15cd6";
-    hash = "sha256-e+elKAcQXTVH2VtW0J4FG2p6bJTWSuxrIrnMHwjaO9I=";
+    rev = "b269c9c3eb05da5e2adf3a512873224e3164dea3";
+    hash = "sha256-SwBLeCa233RMp4lJf3pv7aegy9jd/M/GO7T9jbIuBY8=";
   };
 
   makefile = "Makefile";
