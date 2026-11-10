From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-10-17 -> 0.1-unstable-2026-11-08
Date: Tue, 10 Nov 2026 18:52:04 +0000
Message-ID: <586323.patch.ba2e2cdc170b@nixpkgs.nixlore.dev>
In-Reply-To: <586323@nixpkgs.nixlore.dev>
References: <586323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586323/commits/ba2e2cdc170b1f92e9c62696a7785722ffefa5a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 7a3b01970f07..349bddb68db4 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-10-17";
+  version = "0.1-unstable-2026-11-08";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "6440f0f945d257af30c6f87906fa2d83d2a9d8ab";
-    hash = "sha256-LXH9APvtQBs2rTHxY6Qdd22gGy/T5QuFlqY8+BnBBSg=";
+    rev = "e566f95562ec49d8217c727e914313bf3fdcb08f";
+    hash = "sha256-hB6WyJcegPad9QEgLzJdTgtaX1uCXzbeQAzOVaODSKM=";
   };
 
   nativeBuildInputs = [
