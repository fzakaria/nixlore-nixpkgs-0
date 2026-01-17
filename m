From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] linuxKernel.kernels.linux_zen: 6.18 -> 6.18.1
Date: Sat, 17 Jan 2026 07:12:12 +0000
Message-ID: <480931.patch.d84bf7256f86@nixpkgs.nixlore.dev>
In-Reply-To: <480931@nixpkgs.nixlore.dev>
References: <480931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480931/commits/d84bf7256f860f484182f6055378f3feabfdfca2
X-GitHub-Login: RuboGubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2996a72ab61beab507239f844873bcf3e623b862)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index ee7f85f97393..abf486c1d899 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -16,9 +16,9 @@ let
   variants = {
     # ./update-zen.py zen
     zen = {
-      version = "6.18"; # zen
+      version = "6.18.1"; # zen
       suffix = "zen1"; # zen
-      sha256 = "04bi1xmlllxhmqy9h6y0gnw82bhkh42rzzwc72rn8rknbb7qq8bj"; # zen
+      sha256 = "1y3xp1zf6d1vxqb6crnpp1wn6j4xfcpjd11k05h85ggsq3ry10z5"; # zen
       isLqx = false;
     };
     # ./update-zen.py lqx
