From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2025-12-23 -> 0-unstable-2025-12-29
Date: Fri, 02 Jan 2026 10:27:50 +0000
Message-ID: <476196.patch.d253006042da@nixpkgs.nixlore.dev>
In-Reply-To: <476196@nixpkgs.nixlore.dev>
References: <476196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476196/commits/d253006042daf793c48440d4d935efed5d262cb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/play.nix b/pkgs/applications/emulators/libretro/cores/play.nix
index 3d6575f0bd77..c6eb66b7d234 100644
--- a/pkgs/applications/emulators/libretro/cores/play.nix
+++ b/pkgs/applications/emulators/libretro/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2025-12-23";
+  version = "0-unstable-2025-12-29";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "d0f1375248e3003199cb973a12332b4cc9f0724f";
-    hash = "sha256-uMPlJDjLmXDO9mrnjYu/3Fr5qwBBADUARTMz1hckLJM=";
+    rev = "8de4a71f5215ef38e357ac77a07948eb3424448f";
+    hash = "sha256-e15p6SEwV71l52OEu08WOKPyMH6uNpnURhmTgcyzBaM=";
     fetchSubmodules = true;
   };
 
