From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2005: 0-unstable-2026-07-22 -> 0-unstable-2026-09-26
Date: Tue, 29 Sep 2026 11:46:28 +0000
Message-ID: <568231.patch.f31ea6eb2e72@nixpkgs.nixlore.dev>
In-Reply-To: <568231@nixpkgs.nixlore.dev>
References: <568231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568231/commits/f31ea6eb2e72bf4ec4c7cc7f8f3b9b9174c9dc8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2005.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2005.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2005.nix
index 20a0a12e6bd8..9da9190a21e4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2005.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2005.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "snes9x2005" + lib.optionalString withBlarggAPU "-plus";
-  version = "0-unstable-2026-07-22";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2005";
-    rev = "deb49d80d1836e3e737480a326e31a54c46c04ae";
-    hash = "sha256-UMW+YTzcSZ5CWSyRBYc8y1cDh/CU3Am11rkjSXlyxZA=";
+    rev = "a79dfe9047e7fec58808aefe48ad2bf499c7af11";
+    hash = "sha256-AMpb2uErW9Kf87rJs1+0/9gs8WMa7w90kcxqsOh1RQc=";
   };
 
   makefile = "Makefile";
