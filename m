From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-02-15 -> 0-unstable-2026-02-18
Date: Mon, 23 Feb 2026 15:07:06 +0000
Message-ID: <493356.patch.0a402a22c137@nixpkgs.nixlore.dev>
In-Reply-To: <493356@nixpkgs.nixlore.dev>
References: <493356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493356/commits/0a402a22c13713de44e331dae1d765989286e64e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/fbneo.nix b/pkgs/applications/emulators/libretro/cores/fbneo.nix
index 108f885bb917..6cf85c4655e8 100644
--- a/pkgs/applications/emulators/libretro/cores/fbneo.nix
+++ b/pkgs/applications/emulators/libretro/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-02-15";
+  version = "0-unstable-2026-02-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "946de34101cd59701d66a8d2ec38394a6057740f";
-    hash = "sha256-Alzl84MAkSAr8CkqursthVc1eWn7McsNangjxFAaAQA=";
+    rev = "8046cc52643861f9af98b563477de6243b4fdd9b";
+    hash = "sha256-hG0jAc4bMD334rPmUuj17OriGYynffZDhdhbHoDZYh4=";
   };
 
   makefile = "Makefile";
