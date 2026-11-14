From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.cap32: 4.5.4 -> 0-unstable-2026-10-30
Date: Sat, 14 Nov 2026 13:55:51 +0000
Message-ID: <588183.patch.2d576468aef2@nixpkgs.nixlore.dev>
In-Reply-To: <588183@nixpkgs.nixlore.dev>
References: <588183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588183/commits/2d576468aef22973181261322953888c76c9fea3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/cap32.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/cap32.nix b/pkgs/by-name/li/libretroPackages/cores/cap32.nix
index 442cc03fdfbe..cdd551bfcc51 100644
--- a/pkgs/by-name/li/libretroPackages/cores/cap32.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/cap32.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "cap32";
-  version = "4.5.4";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-cap32";
-    rev = "8e13eb69b46ad231f181391e5f7a775a635b3a63";
-    hash = "sha256-GTHnjLktb7ks9ZiuIQ0X89P5bpach/lfDsPUXgDejSA=";
+    rev = "06ad0da5d003ab8f2359300ebce4cf31d4c55b6e";
+    hash = "sha256-nw7DOXs0Jkm/vNNYmQ3UoqguiQVkxg+Qp8HT/uDHXnA=";
   };
 
   makefile = "Makefile";
