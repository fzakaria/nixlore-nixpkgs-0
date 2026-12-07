From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.66 -> 6.18.67
Date: Mon, 07 Dec 2026 06:30:56 +0000
Message-ID: <598628.patch.405f8c63a200@nixpkgs.nixlore.dev>
In-Reply-To: <598628@nixpkgs.nixlore.dev>
References: <598628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598628/commits/405f8c63a200faeaf5a98fedcfb2df523a65823a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.67-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.66-xanmod1..6.18.67-xanmod1?from_project_id=51590166

(cherry picked from commit 082a17a24338d7a72d8eee2be35fe6a9616c340c)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 91794cc74e4c..9de7ef289e65 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -17,8 +17,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.66";
-      hash = "sha256-n8GcEhI4KfGNRalb2tATcVaBUWNmbijdGM58keWTca0=";
+      version = "6.18.67";
+      hash = "sha256-QlUEcg5gtFUfJF2C3Pd0SYq7JaE2auVBjh8C+1rL5xE=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
