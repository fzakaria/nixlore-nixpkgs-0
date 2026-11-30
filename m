From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003: 0-unstable-2026-11-17 -> 0-unstable-2026-11-22
Date: Mon, 30 Nov 2026 05:23:33 +0000
Message-ID: <595388.patch.6cd45fb4220a@nixpkgs.nixlore.dev>
In-Reply-To: <595388@nixpkgs.nixlore.dev>
References: <595388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595388/commits/6cd45fb4220a00f828fffe5bbe9b9cc203e847fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
index 6547787a7461..a5d5999f1765 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-libretro";
-    rev = "07f262e5d6714fc689e0c634010137d09379b462";
-    hash = "sha256-G+/EWrsPP0yBUa93yvaM78cYaJsR278AdzFhIAnfCCI=";
+    rev = "6db8b53904ec210b09f998b9e2299d650c6d7614";
+    hash = "sha256-XQZOIhvt8EMO9KUNeOl2mct3FAbOPLp3jBd7TlcjeHY=";
   };
 
   # Fix build with GCC 14
