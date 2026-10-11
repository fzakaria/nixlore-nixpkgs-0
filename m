From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.2.9 -> 7.2.10
Date: Sun, 11 Oct 2026 22:25:26 +0000
Message-ID: <572992.patch.8c2bdfe35f6d@nixpkgs.nixlore.dev>
In-Reply-To: <572992@nixpkgs.nixlore.dev>
References: <572992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572992/commits/8c2bdfe35f6dc1aa9df3793bfd9996d5e4342979
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.10-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.9-xanmod1..7.2.10-xanmod1?from_project_id=51590166

(cherry picked from commit c21a6a91d12a9b047a416ae32ce2e60bed46e4da)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 02c77a10b82a..698d447beffe 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.9";
-      hash = "sha256-BQU4U4YdDVxUGasAiCgoZ7jWMkPcTfkHDiimyKIhwQ4=";
+      version = "7.2.10";
+      hash = "sha256-mix9hVthsoqJdf/2vZ/qltl2wb+yIMw8Kw6o5rkkzQg=";
     };
   };
 
