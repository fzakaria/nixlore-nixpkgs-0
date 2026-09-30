From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-09-19 -> 0-unstable-2026-10-11
Date: Wed, 30 Sep 2026 14:42:49 +0000
Message-ID: <568682.patch.86f2cec98934@nixpkgs.nixlore.dev>
In-Reply-To: <568682@nixpkgs.nixlore.dev>
References: <568682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568682/commits/86f2cec98934fb33ce85230c34538e5fdfca9273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index f67e17b5ccd6..47efb7ac12e5 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-10-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "1a0f97270b703c71625c87dee178d778348e540b";
-    hash = "sha256-TjoczvzlcjNvgHWY6bRU/+sYx4IlE8pcPdJwSaiaWts=";
+    rev = "7a2d51d5fa3f72e9b03fed30449ac45b6d6ac8e2";
+    hash = "sha256-P0FQgNOB26Mpze+OwPKoFptlljnntq0MYjyaCr+yGWU=";
     fetchSubmodules = true;
   };
 
