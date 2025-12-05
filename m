From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2025-08-05 -> 0-unstable-2025-12-04
Date: Fri, 05 Dec 2025 13:14:26 +0000
Message-ID: <468098.patch.619551ee4bbe@nixpkgs.nixlore.dev>
In-Reply-To: <468098@nixpkgs.nixlore.dev>
References: <468098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468098/commits/619551ee4bbeae4ec8826ccb72c6740294697025
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
index 63d6ccfd3da7..a95a63558c1d 100644
--- a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
+++ b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2025-08-05";
+  version = "0-unstable-2025-12-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "50d3ddd55b5774da643d90d7ad1e3cbd2c618883";
-    hash = "sha256-l42EKrZH1JwTxpkjl8vTrMsd2NJCeKV9Owgj+EB81eM=";
+    rev = "1da824e13e725a7144f3245324f43d59623974f8";
+    hash = "sha256-Th8VqENewfTeRTH+lONN7ZTMLQ0G6901q6ZBNMgepL4=";
   };
 
   extraBuildInputs = [
