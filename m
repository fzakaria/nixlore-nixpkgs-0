From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella2014: 0-unstable-2026-07-06 -> 0-unstable-2026-09-04
Date: Tue, 08 Sep 2026 09:25:57 +0000
Message-ID: <561213.patch.25fcbb63434d@nixpkgs.nixlore.dev>
In-Reply-To: <561213@nixpkgs.nixlore.dev>
References: <561213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561213/commits/25fcbb63434de69a18e533149340851648c7d084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella2014.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella2014.nix b/pkgs/by-name/li/libretroPackages/cores/stella2014.nix
index 9432548683f3..a33517c2ac94 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella2014.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella2014.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella2014";
-  version = "0-unstable-2026-07-06";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "stella2014-libretro";
-    rev = "4a7da82595d27b8df7af1ecb467a64b642a41bc9";
-    hash = "sha256-uwtYNo6hUR6u2OicFYcbfgCGNlpDfIOF7Q5bNuJ/uMM=";
+    rev = "7d1361e407e63f29e52892655069e5fb4096e691";
+    hash = "sha256-jIDuexx2SgQbqXsSl1EDH2ji65JKXFDX6AevEf3QwJQ=";
   };
 
   makefile = "Makefile";
