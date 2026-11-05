From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx-rearmed: 0-unstable-2026-10-02 -> 0-unstable-2026-10-29
Date: Thu, 05 Nov 2026 11:00:51 +0000
Message-ID: <583575.patch.73a73b6c3f18@nixpkgs.nixlore.dev>
In-Reply-To: <583575@nixpkgs.nixlore.dev>
References: <583575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583575/commits/73a73b6c3f1856d5b146daabc4358840ca42cbe1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
index ce20b6421f0c..48703c09ad4a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx-rearmed.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "pcsx-rearmed";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "pcsx_rearmed";
-    rev = "c8816799b50388e61cfe237fe2cdbb7d8175f20a";
-    hash = "sha256-KAl4SS2sut9U+OFm28ZpgORJk7hG0Mdae+KJlDisdjs=";
+    rev = "7b0e8f8fadfbce3d170d195b9d9eecaabfa08c8e";
+    hash = "sha256-unFJ9NjwOT6I4R2htnKIEkIV4HtdCoYtuj5te806D4Y=";
   };
 
   dontConfigure = true;
