From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbalpha2012: 0-unstable-2024-10-21 -> 0-unstable-2025-12-12
Date: Sun, 14 Dec 2025 11:26:48 +0000
Message-ID: <470701.patch.ab1fe7cfea00@nixpkgs.nixlore.dev>
In-Reply-To: <470701@nixpkgs.nixlore.dev>
References: <470701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470701/commits/ab1fe7cfea00f437c4bf73626c61b108f5acdc0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/fbalpha2012.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix b/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
index 546daaa27b35..fd80db661746 100644
--- a/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
+++ b/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore rec {
   core = "fbalpha2012";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2025-12-12";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbalpha2012";
-    rev = "77167cea72e808384c136c8c163a6b4975ce7a84";
-    hash = "sha256-giEV09dT/e82bmDlRkxpkW04JcsEZc/enIPecqYtg3c=";
+    rev = "c547d8cf3f7748f4094cee658a5d31ec1b79ece4";
+    hash = "sha256-owy8IuJ/dAEbUH7hGCR3oLiI4tYuwsNfRYRl6LmyYfc=";
   };
 
   sourceRoot = "${src.name}/svn-current/trunk";
