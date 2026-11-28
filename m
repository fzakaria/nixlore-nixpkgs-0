From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearcoleco: 1.8.0 -> 1.8.1
Date: Sat, 28 Nov 2026 04:56:02 +0000
Message-ID: <594452.patch.a5f4efe58dbc@nixpkgs.nixlore.dev>
In-Reply-To: <594452@nixpkgs.nixlore.dev>
References: <594452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594452/commits/a5f4efe58dbc9aba2bd323e5c55a0f3522a8d17e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
index eb64d5dc243c..fe194261c476 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -8,13 +8,13 @@
 
 mkLibretroCore (finalAttrs: {
   core = "gearcoleco";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearcoleco";
     tag = finalAttrs.version;
-    hash = "sha256-5ZjA0ZHqha5rubYTG2HkrAreDddeCiG+7cf62V043L0=";
+    hash = "sha256-0/vTbf9ELoBv1A2bwAb6G0jxpx/AhNucVsA9JiKH0vA=";
   };
 
   sourceRoot = "source/platforms/libretro";
