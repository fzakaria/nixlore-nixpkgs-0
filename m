From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-11-13 -> 0-unstable-2026-11-25
Date: Wed, 25 Nov 2026 12:05:08 +0000
Message-ID: <593021.patch.cd7d10fe7928@nixpkgs.nixlore.dev>
In-Reply-To: <593021@nixpkgs.nixlore.dev>
References: <593021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593021/commits/cd7d10fe792833789fb2adecf7fabea32c34b147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index 2a6d7ebe0d38..90ec1546709a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-11-13";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "b10aeadaba18663a7eb3a26f3c87f14d99971f71";
-    hash = "sha256-QSzGsVLr9F+pPuTIUg95yysEWKoyppYT4dbKMPQPLCY=";
+    rev = "5dd6776695bfee261e931a5a3f9315c38f6b6431";
+    hash = "sha256-fSau4x0rvaKDNbbBaXwYhBSZSG4Cc+hxZSQ4oWzo454=";
     fetchSubmodules = true;
   };
 
