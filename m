From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.tgbdual: 0-unstable-2026-04-20 -> 0-unstable-2026-05-11
Date: Fri, 15 May 2026 14:19:33 +0000
Message-ID: <520481.patch.f823ac634370@nixpkgs.nixlore.dev>
In-Reply-To: <520481@nixpkgs.nixlore.dev>
References: <520481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520481/commits/f823ac6343706008e3c09ef637836aa0c64cc839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/tgbdual.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/tgbdual.nix b/pkgs/applications/emulators/libretro/cores/tgbdual.nix
index 1256fe11673f..a8ed81dc7a7a 100644
--- a/pkgs/applications/emulators/libretro/cores/tgbdual.nix
+++ b/pkgs/applications/emulators/libretro/cores/tgbdual.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "tgbdual";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-05-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "tgbdual-libretro";
-    rev = "12540f0b2d3783259a0dce34ac8aa7a86beeaa11";
-    hash = "sha256-l+WiFC5GxbdY9ulmtdqd2iKU7qKoVWqcf4YR/waSVhQ=";
+    rev = "bf816b096f1dca55ea805337d7c9e78d6b98d839";
+    hash = "sha256-HpvgFN37lPZpJqwUdM8qFSGcqUkYsqSCKCLMFHD6ggM=";
   };
 
   makefile = "Makefile";
