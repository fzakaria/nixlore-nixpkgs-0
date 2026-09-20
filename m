From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-09-09 -> 0-unstable-2026-09-19
Date: Sun, 20 Sep 2026 14:34:26 +0000
Message-ID: <565252.patch.6e9962669f0e@nixpkgs.nixlore.dev>
In-Reply-To: <565252@nixpkgs.nixlore.dev>
References: <565252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565252/commits/6e9962669f0ef67468a5313e06765ad021b90641
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index 2ae72ed3a366..f67e17b5ccd6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-09-09";
+  version = "0-unstable-2026-09-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "fad480aced85403350597c5914540a97f6f53549";
-    hash = "sha256-ab2/dl0uSxdreI221sxbTdSVTaNsyjKtRYkl4p60PSA=";
+    rev = "1a0f97270b703c71625c87dee178d778348e540b";
+    hash = "sha256-TjoczvzlcjNvgHWY6bRU/+sYx4IlE8pcPdJwSaiaWts=";
     fetchSubmodules = true;
   };
 
