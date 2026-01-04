From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels.linux_zen: 6.18.2 -> 6.18.3
Date: Sun, 04 Jan 2026 12:48:37 +0000
Message-ID: <476846.patch.fefa74758ae4@nixpkgs.nixlore.dev>
In-Reply-To: <476846@nixpkgs.nixlore.dev>
References: <476846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476846/commits/fefa74758ae4ac09b5a8aee746f1f8b7559c7ce1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dbd29ad86995c60610f9343215b3d5bce22afdf)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index d4f84d52123e..f2679c376c9d 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -16,9 +16,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.18.2"; # zen
-      suffix = "zen2"; # zen
-      sha256 = "1jagav0yp2s09461wrn7vjmhvb92qnhlqdhx6pdza21zbzbscpvj"; # zen
+      version = "6.18.3"; # zen
+      suffix = "zen1"; # zen
+      sha256 = "02iw0lsgb8b3yiqdcf90fn0dgbrlbalgdbzbgn6mpy44ycynl8jc"; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
