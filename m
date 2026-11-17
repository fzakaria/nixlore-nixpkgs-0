From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.63 -> 6.18.64
Date: Tue, 17 Nov 2026 22:03:01 +0000
Message-ID: <589653.patch.725acc707155@nixpkgs.nixlore.dev>
In-Reply-To: <589653@nixpkgs.nixlore.dev>
References: <589653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589653/commits/725acc7071550daca73fd9c8856a93d2dd0fb832
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.64-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.63-xanmod1..6.18.64-xanmod1?from_project_id=51590166

(cherry picked from commit 7a7fc974e100b1215e2ca6dd52e23d0705eda91c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a445fb82d660..9f44f979c66e 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.63";
-      hash = "sha256-x5EQB7YmfNRiJ4QdTbNFUbYL2cWIYaxeuANG8UUUa7U=";
+      version = "6.18.64";
+      hash = "sha256-yuXFJkXizzUuvN92INIz+cVkSZL+cgXWqyKiDgi1qBw=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
