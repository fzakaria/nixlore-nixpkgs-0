From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mrboom: 0-unstable-2024-10-21 -> 0-unstable-2026-03-31
Date: Thu, 02 Apr 2026 10:59:12 +0000
Message-ID: <505984.patch.58d98e76288a@nixpkgs.nixlore.dev>
In-Reply-To: <505984@nixpkgs.nixlore.dev>
References: <505984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505984/commits/58d98e76288adcfa4cde27dbc3253015238a92fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mrboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mrboom.nix b/pkgs/applications/emulators/libretro/cores/mrboom.nix
index 1d6f38bf026a..852182f14ede 100644
--- a/pkgs/applications/emulators/libretro/cores/mrboom.nix
+++ b/pkgs/applications/emulators/libretro/cores/mrboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "mrboom";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "Javanaise";
     repo = "mrboom-libretro";
-    rev = "d011acfbdb2d93ed38bd684ccfa0db79bda1c932";
-    hash = "sha256-DjTSrp38MwdEtUZPTgZYEZHWgv48IN1oHkKsVqmOwII=";
+    rev = "96f89550a3518dffe2e7561c971119a39d90de97";
+    hash = "sha256-EcRXh39mldlI6fcrV1gaL/r1SGvrFe7jo35iQ47nTmo=";
     fetchSubmodules = true;
   };
 
