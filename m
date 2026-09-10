From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.picodrive: 0-unstable-2026-08-20 -> 0-unstable-2026-09-04
Date: Thu, 10 Sep 2026 08:42:45 +0000
Message-ID: <561847.patch.dac01e64f4be@nixpkgs.nixlore.dev>
In-Reply-To: <561847@nixpkgs.nixlore.dev>
References: <561847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561847/commits/dac01e64f4be7aea09a7a0dcd032e7d824fd63e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/picodrive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/picodrive.nix b/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
index ca7cc41cac97..96f13a8eb651 100644
--- a/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/picodrive.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "0-unstable-2026-08-20";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "picodrive";
-    rev = "733c711a477a642fd2006d5a7a581b2790ec36b4";
-    hash = "sha256-fD3NHgPjbEpKNZQNJX4N6PYS+9pR405Szu/sqDDP+9s=";
+    rev = "ab021146b70eef7ec0ac2afe06a94e9b4c16ef74";
+    hash = "sha256-Iza5jKZjLfnqcbbDw9vYLRfl7/++0SoQKBQ15cBYiIo=";
     fetchSubmodules = true;
   };
 
