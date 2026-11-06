From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-10-23 -> 0-unstable-2026-10-30
Date: Fri, 06 Nov 2026 02:50:07 +0000
Message-ID: <583849.patch.94475d0f742e@nixpkgs.nixlore.dev>
In-Reply-To: <583849@nixpkgs.nixlore.dev>
References: <583849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583849/commits/94475d0f742e84687823b72ba64cc50caff8abd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index 78189643abc4..fe3ef6c4ea9a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-10-23";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "4eee99c451f85ebe66d1591de88b892015b23059";
-    hash = "sha256-cLNkrQ5d0llrCtswgbxCI2W1M7wJfK/bvnc0sPTxbuw=";
+    rev = "2de1ce1c3f237b161c126c54ba407990bb86d1e9";
+    hash = "sha256-3yiYAT/fyxcaH1qDBjcDTb+11sHPkiFfebiGO5KugrI=";
   };
 
   makefile = "Makefile";
