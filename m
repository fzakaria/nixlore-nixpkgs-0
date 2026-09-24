From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-09-04 -> 0-unstable-2026-09-23
Date: Thu, 24 Sep 2026 23:32:41 +0000
Message-ID: <566675.patch.f629f3473e89@nixpkgs.nixlore.dev>
In-Reply-To: <566675@nixpkgs.nixlore.dev>
References: <566675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566675/commits/f629f3473e8984a977362fb83edf5aecc59f23a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index e902cc97f722..1e2848300a68 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "a251c76229f1637e433b93e29845039752771b6d";
-    hash = "sha256-AV+1fxtoK+1j7IFl3Mjai6gcfII0kenRdtj4tdl8lt4=";
+    rev = "aceeebed9e7edc8a28652365a064baee9a16e274";
+    hash = "sha256-uZiCA11S6HCXn9BevbtCEpNxqNUvqDOk2UL4XVhAIsw=";
   };
 
   makefile = "Makefile";
