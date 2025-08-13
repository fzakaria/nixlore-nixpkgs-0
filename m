From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2025-03-02 -> 0-unstable-2025-08-05
Date: Wed, 13 Aug 2025 09:59:33 +0000
Message-ID: <433337.patch.6a2302dafeb8@nixpkgs.nixlore.dev>
In-Reply-To: <433337@nixpkgs.nixlore.dev>
References: <433337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433337/commits/6a2302dafeb8da7d19d5fc094a64f0177371fce9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/parallel-n64.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
index 7b4d61f82703..63d6ccfd3da7 100644
--- a/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
+++ b/pkgs/applications/emulators/libretro/cores/parallel-n64.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2025-03-02";
+  version = "0-unstable-2025-08-05";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "f8605345e13c018a30c8f4ed03c05d8fc8f70be8";
-    hash = "sha256-6yb/vrcp0pQpNzngDHhcWC1U4ghtSZ0BVoT5NXd8Gwo=";
+    rev = "50d3ddd55b5774da643d90d7ad1e3cbd2c618883";
+    hash = "sha256-l42EKrZH1JwTxpkjl8vTrMsd2NJCeKV9Owgj+EB81eM=";
   };
 
   extraBuildInputs = [
