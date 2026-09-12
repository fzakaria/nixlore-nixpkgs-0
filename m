From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-saturn: 0-unstable-2026-08-11 -> 0-unstable-2026-09-06
Date: Sat, 12 Sep 2026 14:13:41 +0000
Message-ID: <562604.patch.1ad6f3efb4da@nixpkgs.nixlore.dev>
In-Reply-To: <562604@nixpkgs.nixlore.dev>
References: <562604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562604/commits/1ad6f3efb4dade357565b70644cefabaf7ab1a68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
index daf1a62026ac..b9d1b0bc6eed 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-saturn.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-saturn";
-  version = "0-unstable-2026-08-11";
+  version = "0-unstable-2026-09-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-saturn-libretro";
-    rev = "ed549bdac0e1a830bb794fa720e45c225a45355c";
-    hash = "sha256-uRmkeRuOM2JN5OvuImAxyRyRPjXxCHeAl828304hF0o=";
+    rev = "1382b85dcad2e98ef9a67426a775ba548eaf0c68";
+    hash = "sha256-Ps3GduOqKZYP9gLD7TkSM2EzbuuEsIFCiF2hmgn9D84=";
   };
 
   makefile = "Makefile";
