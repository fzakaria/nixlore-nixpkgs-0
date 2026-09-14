From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.2.6-zen1 -> 7.2.6-zen2
Date: Mon, 14 Sep 2026 23:28:02 +0000
Message-ID: <563372.patch.af96abe325c1@nixpkgs.nixlore.dev>
In-Reply-To: <563372@nixpkgs.nixlore.dev>
References: <563372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563372/commits/af96abe325c1951815a8138bc83e985c119c73e7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog:
https://github.com/zen-kernel/zen-kernel/releases/tag/v7.2.6-zen2
- Diff:
https://github.com/zen-kernel/zen-kernel/compare/v7.2.6-zen1...v7.2.6-zen2

(cherry picked from commit dd8e10c1a72c0d85ae8ed46cd30a3caf1457e7a8)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index f9a338dc45be..870877708037 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -12,7 +12,7 @@ let
   # override options if they need using lib.mkForce (that has 50 priority)
   mkKernelOverride = lib.mkOverride 90;
 
-  suffix = "zen1";
+  suffix = "zen2";
 in
 
 buildLinux (
@@ -27,7 +27,7 @@ buildLinux (
       owner = "zen-kernel";
       repo = "zen-kernel";
       rev = "v${version}-${suffix}";
-      sha256 = "1kfd4rlzwniq87lkk4dl4bvx4dq0wfxpr6fqaz2aqkyl1wncmgmn";
+      sha256 = "0m3nfsyg7gsyfj5zbww62vrz90kaqhg6wds7xpjz65331ssdz0q1";
     };
 
     # This is based on the following source:
