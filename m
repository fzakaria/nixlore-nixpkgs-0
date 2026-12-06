From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.7 -> 7.3.8
Date: Sun, 06 Dec 2026 13:47:30 +0000
Message-ID: <598312.patch.e4193c1f1c5e@nixpkgs.nixlore.dev>
In-Reply-To: <598312@nixpkgs.nixlore.dev>
References: <598312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598312/commits/e4193c1f1c5e6be8c8ca658a2f56cc0d7848e250
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6eeb69362cea07223a457e48a97ff33d4b8ecc9d)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 6823585515d1..a95624287493 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "7.3.7";
+    version = "7.3.8";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "04fwxp2by7dsqjlbbj2l90c1rac3fy5aqjjq3jb5lkz0p0bzwwig";
+      sha256 = "1b3in4rjzdm5ird9vf015j8y6lxqf1mja6mdsmnkq27jmks1ayqz";
     };
 
     # This is based on the following source:
