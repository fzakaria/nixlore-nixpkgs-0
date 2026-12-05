From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-11-25 -> 0-unstable-2026-12-05
Date: Sat, 05 Dec 2026 08:24:45 +0000
Message-ID: <597843.patch.4bc4c5f5dd53@nixpkgs.nixlore.dev>
In-Reply-To: <597843@nixpkgs.nixlore.dev>
References: <597843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597843/commits/4bc4c5f5dd53bbe042a2b1513edd5003d3d94a16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index 90ec1546709a..25e54fe979c8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-05";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "5dd6776695bfee261e931a5a3f9315c38f6b6431";
-    hash = "sha256-fSau4x0rvaKDNbbBaXwYhBSZSG4Cc+hxZSQ4oWzo454=";
+    rev = "7c3551653b8907622fee090a87e3d29c3e8642dc";
+    hash = "sha256-lV0PuMzrgaAC/91hXix7uCa+ccb0o2DyQ8C/hLsRo5A=";
     fetchSubmodules = true;
   };
 
