From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: 7.3.4 -> 7.3.4
Date: Wed, 11 Nov 2026 17:39:29 +0000
Message-ID: <586820.patch.7c68e22c2704@nixpkgs.nixlore.dev>
In-Reply-To: <586820@nixpkgs.nixlore.dev>
References: <586820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586820/commits/7c68e22c2704fd87d2f2d1f442e0141ca6a9e60d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 48f3d3ee9fa5..c27533451eb6 100644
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
-      sha256 = "1x9nfcq4w3w9v7f7pgj5q0gjwkp3max14y1fj1d3m0d51isph3lz";
+      sha256 = "1v2ghlfd9mqr3kvxlhw8wyckr7hzn3hn6wbyjm8l8lvamximnnwk";
     };
 
     # This is based on the following source:
