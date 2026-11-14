From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] libretro.x1: 0-unstable-2026-04-20 -> 0-unstable-2026-08-23
Date: Sat, 14 Nov 2026 01:43:39 +0000
Message-ID: <587931.patch.e7fd613bc970@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/e7fd613bc97004ede5c3d52674c29a9d0a164f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/x1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/x1.nix b/pkgs/by-name/li/libretroPackages/cores/x1.nix
index fc2b0d82c955..6a76f6874dbb 100644
--- a/pkgs/by-name/li/libretroPackages/cores/x1.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/x1.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "x1";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "xmil-libretro";
-    rev = "3e7960a433c3bca820f8b8f5511a2b92bd666829";
-    hash = "sha256-a7Od60evOUk+PierbNRUeRXi0LFDhCSuW9izJ0wmzMY=";
+    rev = "3106aa54ffb244cca4019a6e95dacaa698781bc3";
+    hash = "sha256-uOb4Fxm2Oo8XD0at0QRAzeYJnAVHfieeWRZ60LH5dnY=";
   };
 
   sourceRoot = "source";
