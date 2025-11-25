From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.12.58 -> 6.12.59
Date: Tue, 25 Nov 2025 12:01:17 +0000
Message-ID: <464912.patch.fb471159b60c@nixpkgs.nixlore.dev>
In-Reply-To: <464912@nixpkgs.nixlore.dev>
References: <464912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464912/commits/fb471159b60ca142448bd4cce86377a902871a46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.12/ChangeLog-6.12.59-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.12.58-xanmod1..6.12.59-xanmod1?from_project_id=51590166

(cherry picked from commit e831558c73b6e281ecfe81921f9451b83e3ba814)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index c33c9c5ab551..cf22de1b0430 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.12.58";
-      hash = "sha256-q++L+CxSfkUxA+rVe1O5F4XsJ8Io43EBEIBvFP+rq1Y=";
+      version = "6.12.59";
+      hash = "sha256-IvKN4osLSZmMPeQFUZ05W7YLZYS1HLsxDoAFbi7sxKQ=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
