From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux_xanmod_latest: 6.18.2 -> 6.18.3
Date: Sun, 11 Jan 2026 11:08:10 +0000
Message-ID: <478990.patch.f889c4627e84@nixpkgs.nixlore.dev>
In-Reply-To: <478990@nixpkgs.nixlore.dev>
References: <478990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478990/commits/f889c4627e8455f3835516acae4fd2d175ae8e0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.3-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.2-xanmod1..6.18.3-xanmod1?from_project_id=51590166

(cherry picked from commit f39bb12bcc4a8a51d55ec7bef723660ec92f31c5)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 7699a566ee45..ffb7e438c739 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.18.2";
-      hash = "sha256-LSzoUpQiqVAeboKKyRzKyiYpuUbueJvHTtN5mm8EHL8=";
+      version = "6.18.3";
+      hash = "sha256-Vi3fb9uX9siJS0dwzVkN8lWvJD1xhtuEkI2zcougIFE=";
     };
   };
 
