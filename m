From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2026-09-03 -> 0-unstable-2026-10-24
Date: Sun, 01 Nov 2026 15:37:05 +0000
Message-ID: <581808.patch.bf9d5f8c2b95@nixpkgs.nixlore.dev>
In-Reply-To: <581808@nixpkgs.nixlore.dev>
References: <581808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581808/commits/bf9d5f8c2b95f97c71706e2f8f60281e8e64a325
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/play.nix b/pkgs/by-name/li/libretroPackages/cores/play.nix
index 1e55cd2d5a14..f729941b6c4a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/play.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-09-03";
+  version = "0-unstable-2026-10-24";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "83700b2c31e593bc94e845b4b31b797be84dda59";
-    hash = "sha256-2N8s1ltgey4UNJ2cVntcCF0GJp7KIoovw5oRPAyl9q8=";
+    rev = "1f27232772e484bfb79364b751b84f41f4c87481";
+    hash = "sha256-o3hZg9/ip5zKyLUyFtp6u9ydIYC1eiInBUembyh8y1o=";
     fetchSubmodules = true;
   };
 
