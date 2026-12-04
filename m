From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.6 -> 7.3.7
Date: Fri, 04 Dec 2026 17:19:43 +0000
Message-ID: <597574.patch.7221b34d1350@nixpkgs.nixlore.dev>
In-Reply-To: <597574@nixpkgs.nixlore.dev>
References: <597574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597574/commits/7221b34d13508f542f2cf9a3d004ebfb6824192d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index d2aa9ffb75ab..6823585515d1 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "7.3.6";
+    version = "7.3.7";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "16wzfgnp2mnrmh3bzizqasfxzqynvhm6hq5jq124zxiq7nsikqpj";
+      sha256 = "04fwxp2by7dsqjlbbj2l90c1rac3fy5aqjjq3jb5lkz0p0bzwwig";
     };
 
     # This is based on the following source:
