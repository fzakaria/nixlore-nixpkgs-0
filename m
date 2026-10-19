From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yaziPlugins.time-travel:_0-unstable-2026-01-16_?= =?utf-8?q?=E2=86=92_0-unstable-2026-10-15?=
Date: Mon, 19 Oct 2026 09:43:38 +0000
Message-ID: <575921.patch.bc90a6fb4186@nixpkgs.nixlore.dev>
In-Reply-To: <575921@nixpkgs.nixlore.dev>
References: <575921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575921/commits/bc90a6fb4186e3f796aa91b8f29b4a3d37f6c882
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/iynaix/time-travel.yazi/compare/aaec6e26e525bd146354a5137ec40f1f23257a4e...1cd63a06831b73098fb74e271700f00b6bb439da
---
 pkgs/by-name/ya/yazi/plugins/time-travel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix b/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
index ab79131a3c09..78ac11a868b6 100644
--- a/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "time-travel.yazi";
-  version = "0-unstable-2026-01-16";
+  version = "0-unstable-2026-10-15";
 
   src = fetchFromGitHub {
     owner = "iynaix";
     repo = "time-travel.yazi";
-    rev = "aaec6e26e525bd146354a5137ec40f1f23257a4e";
-    hash = "sha256-/+KiuGUox763dMQvHl1l3+Ci3vL8NwRuKNu9pi3gjyE=";
+    rev = "1cd63a06831b73098fb74e271700f00b6bb439da";
+    hash = "sha256-l5P1A4agmhQGX0Qdni2pL0FQNwFHe5OJgELnKADrqls=";
   };
 
   meta = {
