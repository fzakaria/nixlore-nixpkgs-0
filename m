From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae: 0-unstable-2026-10-07 -> 0-unstable-2026-10-28
Date: Wed, 28 Oct 2026 08:10:27 +0000
Message-ID: <579962.patch.fbc7ace386da@nixpkgs.nixlore.dev>
In-Reply-To: <579962@nixpkgs.nixlore.dev>
References: <579962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579962/commits/fbc7ace386daeb440bc77d8fcc9ced62df0f91d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae.nix b/pkgs/by-name/li/libretroPackages/cores/puae.nix
index b20b31c14119..211a3827f017 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "0-unstable-2026-10-07";
+  version = "0-unstable-2026-10-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "7387937066b1b693816c3b4e2b7a0c601d41363d";
-    hash = "sha256-cU8J5/av8H7cGKmIx09w1yHPGkX01CEF9CNBWFCn6wI=";
+    rev = "e2e31c73368c0b9be814a6e6ff09751aa8fb494e";
+    hash = "sha256-0m4xBr7eG8oSQ5uIhuYIyTnbNkbxdIbzHVuxJvecBzQ=";
   };
 
   makefile = "Makefile";
