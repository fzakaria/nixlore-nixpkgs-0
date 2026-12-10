From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: 0-unstable-2026-11-30 -> 0-unstable-2026-12-10
Date: Thu, 10 Dec 2026 19:30:39 +0000
Message-ID: <600466.patch.4680c6729842@nixpkgs.nixlore.dev>
In-Reply-To: <600466@nixpkgs.nixlore.dev>
References: <600466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600466/commits/4680c672984204ddf191e1f1161e693645bbdec4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/ppsspp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
index 59107760f131..c8a83f8664a9 100644
--- a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
@@ -13,13 +13,13 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "9e430c9729d2c0db6aeb0563d662a6f2c5a7a209";
-    hash = "sha256-esHw345Pyf7qKPbEmL8iwU8RFVQvpCJuBxmc4KRO17Y=";
+    rev = "1b699cdef6ae720fcbc6de4b6d96646df31aa7f7";
+    hash = "sha256-fhNQP0Jq0WCObIwXWVsH2Z4Fx/inS0ECcdCDOddFTgM=";
     fetchSubmodules = true;
   };
 
