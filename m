From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.59 -> 6.18.60
Date: Fri, 30 Oct 2026 22:25:26 +0000
Message-ID: <581160.patch.bb4bf0e0ca1d@nixpkgs.nixlore.dev>
In-Reply-To: <581160@nixpkgs.nixlore.dev>
References: <581160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581160/commits/bb4bf0e0ca1d3acc4d27c0dadf30b79fc1187d31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.60-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.59-xanmod1..6.18.60-xanmod1?from_project_id=51590166

(cherry picked from commit 2ddbb7f3ca8683db0bfb7cffe59e697d6f981d5d)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 0f78bf313696..6407fa98331b 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.59";
-      hash = "sha256-ptzICfzK/yCeCCBtsCSnE11VeuKFBYb/mGqqX9zvQgA=";
+      version = "6.18.60";
+      hash = "sha256-Cr00tBcTVqTccLQ3Ptxx0AvxGs7vvfFT70syY+u+uUc=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
