From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2026-07-11 -> 0-unstable-2026-08-11
Date: Tue, 18 Aug 2026 15:42:36 +0000
Message-ID: <553975.patch.30f07ecd4121@nixpkgs.nixlore.dev>
In-Reply-To: <553975@nixpkgs.nixlore.dev>
References: <553975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553975/commits/30f07ecd4121568a482a81bc6682e75e08770949
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/play.nix b/pkgs/applications/emulators/libretro/cores/play.nix
index 26b3d48ea660..bb1531805713 100644
--- a/pkgs/applications/emulators/libretro/cores/play.nix
+++ b/pkgs/applications/emulators/libretro/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-07-11";
+  version = "0-unstable-2026-08-11";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "50aedca2639521bc498ace0b2be1ea012801a86a";
-    hash = "sha256-ywqwy8HwxigRG/2GfvfpewNjTIeunXH9NtyAH5iUfa8=";
+    rev = "04bde0df87ee7c0e2f0151b51bb2cc22c88541da";
+    hash = "sha256-D9GDf3/y6Et93IRUL4V7o7jBhiSHKGCJDpDbIicDHy4=";
     fetchSubmodules = true;
   };
 
