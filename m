From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes: 0-unstable-2026-09-04 -> 0-unstable-2026-09-19
Date: Sat, 26 Sep 2026 06:45:06 +0000
Message-ID: <567074.patch.66ed1c3013d9@nixpkgs.nixlore.dev>
In-Reply-To: <567074@nixpkgs.nixlore.dev>
References: <567074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567074/commits/66ed1c3013d9ca15c830412a29ecb93006611891
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bsnes.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
index f14533519315..97e91165d724 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "bsnes";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-libretro";
-    rev = "260f5234410d0899f8446882c63d17f891b686e0";
-    hash = "sha256-4wRwgH5JqhI+5U2E0VJbGxeOGoVu4w8szoocWpUDsaI=";
+    rev = "05439f96121d2b9d7ad7a5fc1f29d7eebdcc8c43";
+    hash = "sha256-ayvg/oBDr2atxRIQuMVcj2XKeQdJe8VeU7aZSqHwz5Q=";
   };
 
   makefile = "Makefile";
