From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearcoleco: 1.7.6 -> 1.8.0
Date: Mon, 16 Nov 2026 15:40:08 +0000
Message-ID: <589064.patch.af808a85c6f9@nixpkgs.nixlore.dev>
In-Reply-To: <589064@nixpkgs.nixlore.dev>
References: <589064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589064/commits/af808a85c6f9bf9051bc25286b3eb5612c201696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
index aeb716652005..eb64d5dc243c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -8,13 +8,13 @@
 
 mkLibretroCore (finalAttrs: {
   core = "gearcoleco";
-  version = "1.7.6";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearcoleco";
     tag = finalAttrs.version;
-    hash = "sha256-UJYHk+xuOYXQ2PHQw3SOSKeG775gVU1JCC7rOlejEZM=";
+    hash = "sha256-5ZjA0ZHqha5rubYTG2HkrAreDddeCiG+7cf62V043L0=";
   };
 
   sourceRoot = "source/platforms/libretro";
