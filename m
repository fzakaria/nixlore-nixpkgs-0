From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fuse: 0-unstable-2026-08-12 -> 0-unstable-2026-09-01
Date: Fri, 04 Sep 2026 14:46:41 +0000
Message-ID: <559917.patch.b19bda4d319d@nixpkgs.nixlore.dev>
In-Reply-To: <559917@nixpkgs.nixlore.dev>
References: <559917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559917/commits/b19bda4d319d96137468918bc429d1ec67761e9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fuse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fuse.nix b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
index c0898c5bad40..b599532a5fee 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fuse.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fuse";
-  version = "0-unstable-2026-08-12";
+  version = "0-unstable-2026-09-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fuse-libretro";
-    rev = "2a5f1d43fec729063203605c39cc40f2957c47a1";
-    hash = "sha256-10Xr4bygSfORx4apDCGJFrni9dzBn0dCCb4ogm4GxyY=";
+    rev = "7d9826bdc1e4faf658293fa94a16cea81fd26bba";
+    hash = "sha256-/NAkYUPQQGqEBwd3U+sge2EFpGsDvGMKMYQym1xLmRA=";
   };
 
   meta = {
