From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-11-08 -> 0-unstable-2026-11-21
Date: Sat, 21 Nov 2026 12:23:03 +0000
Message-ID: <591263.patch.f7fa0180d64a@nixpkgs.nixlore.dev>
In-Reply-To: <591263@nixpkgs.nixlore.dev>
References: <591263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591263/commits/f7fa0180d64a7842c3bc30150244a53c83cd040a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index 3f19033ca46a..db1e4b551252 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "77016b4dff6c76beba08d24ea1c61ed2750bc0a7";
-    hash = "sha256-QoKdQrT5/oF81wfEKy9WnwFy5rj2x8vVk5RHSHdiw+4=";
+    rev = "2cfc5f304fe8b1db65e464efaa50fa46f273c472";
+    hash = "sha256-Pcf1t/eLZHNm0+onuIzLh85TAfYkNpacloDV0AoUYjY=";
   };
 
   makefile = "Makefile";
