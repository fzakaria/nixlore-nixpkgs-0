From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.genesis-plus-gx: 0-unstable-2026-09-12 -> 0-unstable-2026-10-02
Date: Wed, 07 Oct 2026 17:06:09 +0000
Message-ID: <571419.patch.1aab089368ff@nixpkgs.nixlore.dev>
In-Reply-To: <571419@nixpkgs.nixlore.dev>
References: <571419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571419/commits/1aab089368ff42d0b42f1c073cceb60377afdb55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
index db1b512dc0c7..1882b0ee9d1a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/genesis-plus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "0-unstable-2026-09-12";
+  version = "0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "Genesis-Plus-GX";
-    rev = "c2838c7dc4236fc2fe94e5dbd08b41486067918e";
-    hash = "sha256-sqic7mFeuhmW8fPB2WaEE1CJxSxB0pgFzoWX+DPirqM=";
+    rev = "58c341487e5bfcf979ea68413c7987633adb0c56";
+    hash = "sha256-Jp4Txdt8Zg/GL/qsQunu+X+hB3TXPFlk8+lpLdSqmIg=";
   };
 
   meta = {
