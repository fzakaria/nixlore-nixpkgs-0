From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fuse: 0-unstable-2026-09-06 -> 0-unstable-2026-09-26
Date: Tue, 06 Oct 2026 07:11:49 +0000
Message-ID: <570790.patch.ed5f9da18165@nixpkgs.nixlore.dev>
In-Reply-To: <570790@nixpkgs.nixlore.dev>
References: <570790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570790/commits/ed5f9da18165fa2ab588bf31fd604dd3824f0aa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fuse.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fuse.nix b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
index 9b71cc4056bf..d94d8ceaa6fe 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fuse.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fuse.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fuse";
-  version = "0-unstable-2026-09-06";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fuse-libretro";
-    rev = "958105a90ad2b5825ad002ba563cc3f9f879d763";
-    hash = "sha256-pJbknBsJRlpNujefW6Oll7Dd1khnOyS0cZeNeiIUb4g=";
+    rev = "e997e2bc32c888348f862f69f2c53babfedf7791";
+    hash = "sha256-QAHWuyqmlAvzDzJL6qEvTlCfzltbFPZf/XPCvo/TTcE=";
   };
 
   meta = {
