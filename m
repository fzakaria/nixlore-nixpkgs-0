From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.16.9 -> 6.16.10
Date: Sat, 04 Oct 2025 11:29:42 +0000
Message-ID: <448520.patch.3a8446a64554@nixpkgs.nixlore.dev>
In-Reply-To: <448520@nixpkgs.nixlore.dev>
References: <448520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448520/commits/3a8446a6455415d070b1a985595f4ebcfa4aff89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.16/ChangeLog-6.16.10-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.16.9-xanmod1..6.16.10-xanmod1?from_project_id=51590166

(cherry picked from commit 09fafc11e2efd565c5b9e4ab4e1c55253c980001)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index fd66982fe75d..4cfc8ee59f6f 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.16.9";
-      hash = "sha256-Qu7P5l9Wz0gpptdloDUZRgOVeqXTJWq4q2AXNls6nBY=";
+      version = "6.16.10";
+      hash = "sha256-TCMx1Sx/9o8oGOLVfsIvYZoe+FHs5zL+n/tGYevObI0=";
     };
   };
 
