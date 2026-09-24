From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2026-09-04 -> 0-unstable-2026-09-24
Date: Thu, 24 Sep 2026 22:37:18 +0000
Message-ID: <566665.patch.9f109bd3c695@nixpkgs.nixlore.dev>
In-Reply-To: <566665@nixpkgs.nixlore.dev>
References: <566665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566665/commits/9f109bd3c6955c4f196bded150638ea44d4e70f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index e01e337e7bdb..db08deea0c95 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-24";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "4fc9a9312baaf34963847f884961ad9793fbbc1d";
-    hash = "sha256-X/5zagYp2ma2HkIG46ttDrcElQ8695FvvKeDb6EDOvY=";
+    rev = "9069f39340f2d2b1795df8e71bb1d3d0fbc76598";
+    hash = "sha256-mZMddr5uaJusRKkFet2c0/M//FOnx1hFB92Ios84RVI=";
     fetchSubmodules = true;
   };
 
