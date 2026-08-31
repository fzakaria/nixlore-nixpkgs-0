From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-07-29 -> 0-unstable-2026-08-31
Date: Mon, 31 Aug 2026 15:05:29 +0000
Message-ID: <558434.patch.167b408b0610@nixpkgs.nixlore.dev>
In-Reply-To: <558434@nixpkgs.nixlore.dev>
References: <558434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558434/commits/167b408b061022598f0ac91b04f6efce6ad6e20f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 73ebc6fec6c7..735a9efa3c5b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-07-29";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "154a467c3a1ba6fa1d85c6776ac4f3b27558e5ad";
-    hash = "sha256-oD0JCgb6csW+LC7TsF2ei7OEaDY5fzj5B8MyKCrr+SU=";
+    rev = "8cf47460afc2732e9d4a17e72d1e4830e7a7fa6e";
+    hash = "sha256-ppVJiiLf/GvdunIFRl4czqCr3/Rd+rpirRBjdVH38mk=";
   };
 
   makefile = "Makefile";
