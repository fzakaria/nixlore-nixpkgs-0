From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2025-12-29 -> 0-unstable-2026-01-05
Date: Thu, 08 Jan 2026 12:29:04 +0000
Message-ID: <478056.patch.19f89162cb1e@nixpkgs.nixlore.dev>
In-Reply-To: <478056@nixpkgs.nixlore.dev>
References: <478056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478056/commits/19f89162cb1ee7f66bb06bedba8a5fbf598bb482
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/play.nix b/pkgs/applications/emulators/libretro/cores/play.nix
index c6eb66b7d234..86c8083763e7 100644
--- a/pkgs/applications/emulators/libretro/cores/play.nix
+++ b/pkgs/applications/emulators/libretro/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2025-12-29";
+  version = "0-unstable-2026-01-05";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "8de4a71f5215ef38e357ac77a07948eb3424448f";
-    hash = "sha256-e15p6SEwV71l52OEu08WOKPyMH6uNpnURhmTgcyzBaM=";
+    rev = "bb6896e8cfd7346b0ddecb43752c854f1c7866f1";
+    hash = "sha256-tmIQz7bVuIR1htedyCpOBPn3icr1uiOQ01iFJRhxi9s=";
     fetchSubmodules = true;
   };
 
