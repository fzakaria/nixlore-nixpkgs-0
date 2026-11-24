From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.genesis-plus-gx: 0-unstable-2026-11-09 -> 0-unstable-2026-11-23
Date: Tue, 24 Nov 2026 04:43:16 +0000
Message-ID: <592424.patch.811ddb25a48f@nixpkgs.nixlore.dev>
In-Reply-To: <592424@nixpkgs.nixlore.dev>
References: <592424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592424/commits/811ddb25a48f13816d535aa0606ed32b6f67cd32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
index bdc7c76c56dd..64078acf06f9 100644
--- a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "Genesis-Plus-GX";
-    rev = "b9c2316441978d4015ba30e9a95d9b0e6f8ee981";
-    hash = "sha256-QjHIIrP90N2Ws/CSFkaI3krp8YXSU6JnVFh3QuI05Cs=";
+    rev = "099c962e7374eb84cae9bba180c9e0e49e767b40";
+    hash = "sha256-WP2e32TodVLoDAk0EChSM2dn1SNOvmsYnx+8IktEFMM=";
   };
 
   meta = {
