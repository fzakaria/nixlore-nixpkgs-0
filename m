From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.18.55 -> 6.18.56
Date: Sun, 11 Oct 2026 22:25:25 +0000
Message-ID: <572992.patch.7994f5f0f0ef@nixpkgs.nixlore.dev>
In-Reply-To: <572992@nixpkgs.nixlore.dev>
References: <572992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572992/commits/7994f5f0f0ef6b08b077f18a99bc1c1eb7661b50
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.56-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.55-xanmod1..6.18.56-xanmod1?from_project_id=51590166

(cherry picked from commit 4fdfe61260876742ca1bcdae9552086917b35354)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 7106cca710db..02c77a10b82a 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.55";
-      hash = "sha256-iaXQh/16QepauEYqDTrDpb2nR/pYpXVFbjAh4PFbf4Q=";
+      version = "6.18.56";
+      hash = "sha256-kUTu56sFisfwyJfa0svToWAEkDBhPmNQbBNWkidBRLM=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
