From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce-fast: 0-unstable-2026-09-25 -> 0-unstable-2026-10-02
Date: Tue, 13 Oct 2026 15:18:11 +0000
Message-ID: <573630.patch.c1c6f1f268ad@nixpkgs.nixlore.dev>
In-Reply-To: <573630@nixpkgs.nixlore.dev>
References: <573630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573630/commits/c1c6f1f268ad08b6d89a2474a9a2f5bbe2699695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
index 296747e041d7..a82bbcb5c932 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce-fast.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce-fast";
-  version = "0-unstable-2026-09-25";
+  version = "0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-fast-libretro";
-    rev = "1c693c630121366f0b819d785762f1ce5b3a68d0";
-    hash = "sha256-nqGNsytO+L7JVBP+6DzxIsO3XDPGCiZmfO5VXco1urI=";
+    rev = "3f946f277aef3aa99a95551618bbcd1dd2bda0d9";
+    hash = "sha256-tr1uKJckzhnUctDZ+2jvYP6aN2D9dZR3orrbkbl24eQ=";
   };
 
   makefile = "Makefile";
