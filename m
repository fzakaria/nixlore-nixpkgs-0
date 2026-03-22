From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_zen: 6.18.13 -> 6.19.9
Date: Sun, 22 Mar 2026 16:46:49 +0000
Message-ID: <502245.patch.f5a1a866f511@nixpkgs.nixlore.dev>
In-Reply-To: <502245@nixpkgs.nixlore.dev>
References: <502245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502245/commits/f5a1a866f51150649f95d31bf964ad99f39a4d92
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zen kernel 6.19.9 already had the IOMMU patch applied.
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index a403b0be58b0..6ad536df95fc 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -18,7 +18,7 @@ in
 buildLinux (
   args
   // rec {
-    version = "6.18.13";
+    version = "6.19.9";
     pname = "linux-zen";
     modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
     isZen = true;
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "0x6s3pa7c6zlvr3w2fv6i15v54cy1pschvgk7b4vrzx1bcrjdxf7";
+      hash = "sha256-pn9f8C0cMu0YDEYpl35G6GzAZrVKi8l9OZnUZlGzlCc=";
     };
 
     # This is based on the following source:
