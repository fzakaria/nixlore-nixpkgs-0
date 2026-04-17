From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2026-04-07 -> 0-unstable-2026-04-13
Date: Fri, 17 Apr 2026 10:17:33 +0000
Message-ID: <510844.patch.721d31c42e52@nixpkgs.nixlore.dev>
In-Reply-To: <510844@nixpkgs.nixlore.dev>
References: <510844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510844/commits/721d31c42e529de04a7d93193dff5baa254ec10e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/play.nix b/pkgs/applications/emulators/libretro/cores/play.nix
index 8babb39b5a13..b5612cca5900 100644
--- a/pkgs/applications/emulators/libretro/cores/play.nix
+++ b/pkgs/applications/emulators/libretro/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-04-07";
+  version = "0-unstable-2026-04-13";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "d862ad9cae6c76cbe494db54fa985f21bfcef2a8";
-    hash = "sha256-//P/ApU/36TamIMepjoBWsUHs2tR5K47V9Gf5HG3goE=";
+    rev = "3fc06a0e010a85aa296eabab266697f8012a8d74";
+    hash = "sha256-OKvsJqgn561ncoGnPweuMsrdcrY/r7rSlv+Ow05wxBY=";
     fetchSubmodules = true;
   };
 
