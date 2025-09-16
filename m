From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2025-08-25 -> 0-unstable-2025-09-12
Date: Tue, 16 Sep 2025 14:27:09 +0000
Message-ID: <443452.patch.2a3cfd6d20eb@nixpkgs.nixlore.dev>
In-Reply-To: <443452@nixpkgs.nixlore.dev>
References: <443452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443452/commits/2a3cfd6d20eb2e591f8b72470c8fb90f1a1dda17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/play.nix b/pkgs/applications/emulators/libretro/cores/play.nix
index 59c700913f2b..8a47ca54ecd4 100644
--- a/pkgs/applications/emulators/libretro/cores/play.nix
+++ b/pkgs/applications/emulators/libretro/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2025-08-25";
+  version = "0-unstable-2025-09-12";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "fe54d0a413f8e7268bc8a321e691a562edd6b257";
-    hash = "sha256-d+bVkM8BsZ9eiHaSNCC4b156EjOqyQn93lOyy6FLbks=";
+    rev = "19b3995e6d09d9cbd4de9871ad94ea183ca53a6e";
+    hash = "sha256-6oZIZFnB2S7u4xxrOAfDPiql0biiXRMGD1iiPhFgCWc=";
     fetchSubmodules = true;
   };
 
