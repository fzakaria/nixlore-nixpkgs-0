From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.np2kai: 0-unstable-2026-02-01 -> 0-unstable-2026-02-08
Date: Sat, 14 Feb 2026 05:52:59 +0000
Message-ID: <490305.patch.3304382a46bd@nixpkgs.nixlore.dev>
In-Reply-To: <490305@nixpkgs.nixlore.dev>
References: <490305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490305/commits/3304382a46bdfb63310ccf9bd45ba6e1cab9c7c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/np2kai.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/np2kai.nix b/pkgs/applications/emulators/libretro/cores/np2kai.nix
index 6fbd92989010..4d37114b8c1b 100644
--- a/pkgs/applications/emulators/libretro/cores/np2kai.nix
+++ b/pkgs/applications/emulators/libretro/cores/np2kai.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "np2kai";
-  version = "0-unstable-2026-02-01";
+  version = "0-unstable-2026-02-08";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "15676585b9a370e874ea9309252bd8236df3f642";
-    hash = "sha256-Zaay3JYCjv1eohNTC/9AYD0ZrvNaz9X4A4D6CkB/n+4=";
+    rev = "44c8a8c61640f2d5476af5224dbd88a36079f45d";
+    hash = "sha256-aWiFCG47ckN+b+wdxsXQmnLwGYfkhxkjYv7EMQTFgkU=";
     fetchSubmodules = true;
   };
 
