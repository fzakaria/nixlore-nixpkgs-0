From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx-rearmed: 0-unstable-2026-09-05 -> 0-unstable-2026-10-02
Date: Thu, 01 Oct 2026 12:44:08 +0000
Message-ID: <569017.patch.a83468fd9107@nixpkgs.nixlore.dev>
In-Reply-To: <569017@nixpkgs.nixlore.dev>
References: <569017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569017/commits/a83468fd91079af9d77ffaee350c5dbcd30cce8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
index 3cce373692e3..ce20b6421f0c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "pcsx-rearmed";
-  version = "0-unstable-2026-09-05";
+  version = "0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "pcsx_rearmed";
-    rev = "8625c395a24411f8c77e69802b516df9c613a712";
-    hash = "sha256-Kup3qx3/ylAEO7lwjdesLkOclcqJN8UMeB5OFIaax5c=";
+    rev = "c8816799b50388e61cfe237fe2cdbb7d8175f20a";
+    hash = "sha256-KAl4SS2sut9U+OFm28ZpgORJk7hG0Mdae+KJlDisdjs=";
   };
 
   dontConfigure = true;
