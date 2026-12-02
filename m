From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fuse: 0-unstable-2026-09-26 -> 0-unstable-2026-12-01
Date: Wed, 02 Dec 2026 14:05:27 +0000
Message-ID: <596612.patch.5fe13af1ae30@nixpkgs.nixlore.dev>
In-Reply-To: <596612@nixpkgs.nixlore.dev>
References: <596612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596612/commits/5fe13af1ae304080824651a0329c979dd974490d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fuse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fuse.nix b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
index d94d8ceaa6fe..a2823103edd4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fuse.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fuse";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fuse-libretro";
-    rev = "e997e2bc32c888348f862f69f2c53babfedf7791";
-    hash = "sha256-QAHWuyqmlAvzDzJL6qEvTlCfzltbFPZf/XPCvo/TTcE=";
+    rev = "39559bf211b1e9ede352898957f931f404a74fbc";
+    hash = "sha256-pCgzCVP4bIowvyIq6cVma8+mtBYUKNLZWRs0qpOxKAQ=";
   };
 
   meta = {
