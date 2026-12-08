From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearcoleco: 1.8.1 -> 1.8.2
Date: Tue, 08 Dec 2026 02:58:56 +0000
Message-ID: <599054.patch.9a9df525f83b@nixpkgs.nixlore.dev>
In-Reply-To: <599054@nixpkgs.nixlore.dev>
References: <599054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599054/commits/9a9df525f83b6826888d42dd6af6c0ab51c7dfc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
index 4bc9880faec7..e8fb201e80c8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -8,13 +8,13 @@
 
 mkLibretroCore (finalAttrs: {
   core = "gearcoleco";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearcoleco";
     tag = finalAttrs.version;
-    hash = "sha256-0/vTbf9ELoBv1A2bwAb6G0jxpx/AhNucVsA9JiKH0vA=";
+    hash = "sha256-scVvp1PlAkldPYWmluLjQFmXkYlmOCB/sKIGz95t3kY=";
   };
 
   sourceRoot = "source/platforms/libretro";
