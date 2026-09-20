From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.uzem: 0-unstable-2026-04-20 -> 0-unstable-2026-08-23
Date: Sun, 20 Sep 2026 10:21:27 +0000
Message-ID: <565195.patch.c2ef699c3d64@nixpkgs.nixlore.dev>
In-Reply-To: <565195@nixpkgs.nixlore.dev>
References: <565195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565195/commits/c2ef699c3d644b37b61dadfed2f5ceb56dc0bef6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/uzem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/uzem.nix b/pkgs/by-name/li/libretroPackages/cores/uzem.nix
index 56fc499ad67d..c133c46280d1 100644
--- a/pkgs/by-name/li/libretroPackages/cores/uzem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/uzem.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "uzem";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uzem";
-    rev = "d4fe82c38bf3fc789b955bcfcc81dc2e3a2ea89f";
-    hash = "sha256-zS2Sr/IP/kAQoXNhRH37ZfQevVKVQAKlNwlaC43dkuw=";
+    rev = "d991ee94547c8294abc1c4cb73d63116aa58b5bc";
+    hash = "sha256-EVvcJ2eBiTAG2paYsE6cPgFaRh70rRto6riZRuarbm0=";
   };
 
   makefile = "Makefile";
