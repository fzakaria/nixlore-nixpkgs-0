From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.swanstation: 0-unstable-2026-09-17 -> 0-unstable-2026-10-08
Date: Thu, 08 Oct 2026 08:03:37 +0000
Message-ID: <571638.patch.9cad14bfaeb0@nixpkgs.nixlore.dev>
In-Reply-To: <571638@nixpkgs.nixlore.dev>
References: <571638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571638/commits/9cad14bfaeb0cbede0c9b004e025b4c2cf6e7a5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/swanstation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
index cca79bc51c2d..5efab93d0601 100644
--- a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "swanstation";
-  version = "0-unstable-2026-09-17";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "swanstation";
-    rev = "b6c30a7b270a3f68ac41f268eafdfa678d17dea2";
-    hash = "sha256-b/vrvb23QOkZJb6GIpNxwYu5SpJ0s1NjdSAFJlcQMk0=";
+    rev = "1db8c9b6866d9d22ee79447762e943a1635d2133";
+    hash = "sha256-7ynR2+HzaKgoWyVfn/9ep/wbweANvGujhq269pSNyVo=";
   };
 
   extraNativeBuildInputs = [ cmake ];
