From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.genesis-plus-gx: 0-unstable-2026-10-30 -> 0-unstable-2026-11-09
Date: Wed, 11 Nov 2026 19:06:20 +0000
Message-ID: <586867.patch.b92653070a65@nixpkgs.nixlore.dev>
In-Reply-To: <586867@nixpkgs.nixlore.dev>
References: <586867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586867/commits/b92653070a6541d614ccfb2e169683f4322dce06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
index 6518d9e25234..bdc7c76c56dd 100644
--- a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "0-unstable-2026-10-30";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "Genesis-Plus-GX";
-    rev = "f27655b592ef43f317272d79883bcaa10d3ac8ad";
-    hash = "sha256-IdQbyEOGz4QDUQNmkWpHWwiF8oBjA1FpMxPNnrmWhzA=";
+    rev = "b9c2316441978d4015ba30e9a95d9b0e6f8ee981";
+    hash = "sha256-QjHIIrP90N2Ws/CSFkaI3krp8YXSU6JnVFh3QuI05Cs=";
   };
 
   meta = {
