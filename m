From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2025-11-04 -> 0.1-unstable-2025-11-16
Date: Mon, 17 Nov 2025 08:37:09 +0000
Message-ID: <462519.patch.4d27a74a876c@nixpkgs.nixlore.dev>
In-Reply-To: <462519@nixpkgs.nixlore.dev>
References: <462519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462519/commits/4d27a74a876ced89b514a2fac066fdb9f79597e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 46915310b234..a46a6897955f 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2025-11-04";
+  version = "0.1-unstable-2025-11-16";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "d5d1ba5bbe9f5bc78ea0202490a3432465d5f154";
-    hash = "sha256-91smzkVY+SC5zBp0v7VkIkMCZX0vs6ivPnKTyw3ZkW4=";
+    rev = "1228c536516c9e73a863c6bbe7776d692c6abe79";
+    hash = "sha256-3lfKoLwqE10KT1azerOU6EknwYGwvonwpvZSZ3Qx3XI=";
   };
 
   nativeBuildInputs = [
