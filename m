From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-10-30 -> 0-unstable-2026-11-27
Date: Sun, 29 Nov 2026 14:41:18 +0000
Message-ID: <595061.patch.25beaadf6322@nixpkgs.nixlore.dev>
In-Reply-To: <595061@nixpkgs.nixlore.dev>
References: <595061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595061/commits/25beaadf632273d04ffcc1ab8651f59c81c2852e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index fe3ef6c4ea9a..e0b5ff00d89b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-10-30";
+  version = "0-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "2de1ce1c3f237b161c126c54ba407990bb86d1e9";
-    hash = "sha256-3yiYAT/fyxcaH1qDBjcDTb+11sHPkiFfebiGO5KugrI=";
+    rev = "2e08e70fdb558ad865b738d48ffab5b03c4716e7";
+    hash = "sha256-GVoQ3YAIsOBc3WKf9CBy20nE+ybtJxRqb13orXp+WZQ=";
   };
 
   makefile = "Makefile";
