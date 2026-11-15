From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.apfs: 0.3.21-unstable-2025-08-15 -> 0.3.22
Date: Sun, 15 Nov 2026 18:37:53 +0000
Message-ID: <588697.patch.fa6952e610a4@nixpkgs.nixlore.dev>
In-Reply-To: <588697@nixpkgs.nixlore.dev>
References: <588697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588697/commits/fa6952e610a4a171860653a1a49c1d0205db16f0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apfs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
index 011a9ead164e..8e953937627f 100644
--- a/pkgs/os-specific/linux/apfs/default.nix
+++ b/pkgs/os-specific/linux/apfs/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  tag = "0.3.21-unstable-2025-08-15";
+  tag = "0.3.22";
 in
 stdenv.mkDerivation {
   pname = "apfs";
@@ -17,8 +17,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "linux-apfs";
     repo = "linux-apfs-rw";
-    rev = "a10279ce663bdbe4d32baef83930e5ba7d69d7df";
-    hash = "sha256-4om16XuBURnOVK4SOrPu1Aj/p5F9/SA4tajo6HMDgI0=";
+    tag = "v${tag}";
+    hash = "sha256-yefZl/QHB5sj0571W6MTxshUxkMvPRbDBcTC8kyMBgk=";
   };
 
   hardeningDisable = [ "pic" ];
