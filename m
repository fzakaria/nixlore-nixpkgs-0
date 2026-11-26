From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prboom: 0-unstable-2026-10-18 -> 0-unstable-2026-11-22
Date: Thu, 26 Nov 2026 20:22:15 +0000
Message-ID: <593820.patch.a487a6d5b261@nixpkgs.nixlore.dev>
In-Reply-To: <593820@nixpkgs.nixlore.dev>
References: <593820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593820/commits/a487a6d5b261d2667a11b456076a530d075ad1a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/prboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/prboom.nix b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
index caebb20bcb62..c555cd9510b7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/prboom.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "0-unstable-2026-10-18";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-prboom";
-    rev = "4849268e7342494193f2bbf2d0128a751cf58da7";
-    hash = "sha256-1U3GBLISNCeRJkM5fQQ6dRhfw3vzK6ZIFf3S/fxdPZc=";
+    rev = "ab781e69a8bdb1e8b086df960b09a786f69850f1";
+    hash = "sha256-z4q/NUj05sTkq/YePL3kPhuFovkouVRDx/D+RAKmJf8=";
   };
 
   makefile = "Makefile";
