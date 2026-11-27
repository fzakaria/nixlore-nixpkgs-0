From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mupen64plus: 0-unstable-2026-10-22 -> 0-unstable-2026-11-24
Date: Fri, 27 Nov 2026 07:48:22 +0000
Message-ID: <594003.patch.088f6468cf70@nixpkgs.nixlore.dev>
In-Reply-To: <594003@nixpkgs.nixlore.dev>
References: <594003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594003/commits/088f6468cf70f75c8184d09dfb303d7a79d6bc22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
index a83c0c1d8363..f6ea06fbda5e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
@@ -12,13 +12,13 @@
 }:
 mkLibretroCore {
   core = "mupen64plus-next";
-  version = "0-unstable-2026-10-22";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mupen64plus-libretro-nx";
-    rev = "15bada85906593376e8fd697f1b0b3af3a20f512";
-    hash = "sha256-mzEsTWERnOcrb60NHhPJVuHaf/TVWsNuMnhTv/KP4yE=";
+    rev = "8623e490a8773fcb6c10f424cebbdb0ac44e88ea";
+    hash = "sha256-Got4Q50hRuNZYx3fN86vv9ZSiu2M11bfr0vEtaFxzco=";
   };
 
   # Fix for GCC 14
