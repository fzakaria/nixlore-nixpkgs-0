From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.2.7 -> 7.2.8
Date: Sat, 26 Sep 2026 08:57:30 +0000
Message-ID: <567106.patch.6634d105518c@nixpkgs.nixlore.dev>
In-Reply-To: <567106@nixpkgs.nixlore.dev>
References: <567106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567106/commits/6634d105518c45c6762e51776d24d78610a3da30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.8-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.7-xanmod1..7.2.8-xanmod1?from_project_id=51590166

(cherry picked from commit 1f1e5214c6bc70d6042ea4aaf83fc61155e9978e)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index ca507f24aedf..48c5f29ceb97 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.7";
-      hash = "sha256-QeEJiBJfQloehzZppWX8zvL43UGSMa4xUicA1VXN6f0=";
+      version = "7.2.8";
+      hash = "sha256-jHCIFm1xI3T/2Zl0h91Nf6oAr4ozIPQSYRFo92KmOfc=";
     };
   };
 
