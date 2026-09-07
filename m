From: "goober" <149829787+Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.1.10 -> 7.2.3
Date: Mon, 07 Sep 2026 02:36:24 +0000
Message-ID: <560751.patch.97fb98622ad4@nixpkgs.nixlore.dev>
In-Reply-To: <560751@nixpkgs.nixlore.dev>
References: <560751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560751/commits/97fb98622ad4e6e096ea24764e3b1587d470dcfb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk if the bot is broken, it seems likely.  NixOS has gotten way behind in zen kernel updates. the last 7.1.10 commit wasn't automated either.

(cherry picked from commit b6c9cb05370a7c05ad2930b9006b6923c5d385bd)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 0d8d5919790a..351eb6d8235c 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "7.1.10";
+    version = "7.2.3";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "0c01cnamvl3mdc1rm7pjpcy5s6s9yamfkg413zn7k2xwkjig8b08";
+      sha256 = "033njpi0wrgq1619xncsz5ixzy1m2arqwdfnq11hng0j2qnxiw4h";
     };
 
     # This is based on the following source:
