From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] linux_xanmod: 6.18.25 -> 6.18.27
Date: Tue, 19 May 2026 10:46:40 +0000
Message-ID: <521895.patch.3d604281e60c@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/3d604281e60c7f586d7d1a1f2e5f610d7987bea4
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.18/ChangeLog-6.18.27-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.18.25-xanmod1..6.18.27-xanmod1?from_project_id=51590166

(cherry picked from commit d83e1ebe1f1661077c4fbbe57d9a32f099d5f060)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 1ae1fd8ceb6f..492d8aa09e31 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -15,8 +15,8 @@ let
   variants = {
     # ./update-xanmod.sh lts
     lts = {
-      version = "6.18.25";
-      hash = "sha256-MC2hFOGC7WL0mrD4JEeCgRCNBYBYDt63jIP+HCgnTAg=";
+      version = "6.18.27";
+      hash = "sha256-KfCMx6MJw0ELaE12vPC4V5AJV8/EFHLVAUaJS1POl40=";
       isLTS = true;
     };
     # ./update-xanmod.sh main
