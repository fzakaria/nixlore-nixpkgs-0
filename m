From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-11-30 -> 0-unstable-2026-12-10
Date: Fri, 11 Dec 2026 05:41:58 +0000
Message-ID: <600638.patch.f7cb42adf347@nixpkgs.nixlore.dev>
In-Reply-To: <600638@nixpkgs.nixlore.dev>
References: <600638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600638/commits/f7cb42adf347ea423ce4fc0d5b3924842b0d86dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index abb2d57baca0..c5f14c80fe8a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "86b12a842ebc229e4ba8cbe3afa363f9eea5d607";
-    hash = "sha256-5eFIEoDg0hbBOHhwTQ+tYQbPagwoHPvTr6/wzpCpVqs=";
+    rev = "cc209dad7fdb56bf66adde3f3cd93588a062d25c";
+    hash = "sha256-VUnwjTzPXDMyA+scWWBFb1OZaznv81QZCaa42P3qIp4=";
   };
 
   makefile = "Makefile";
