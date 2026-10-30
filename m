From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 7.2.13 -> 7.2.14
Date: Fri, 30 Oct 2026 22:25:27 +0000
Message-ID: <581160.patch.95aae8e8c237@nixpkgs.nixlore.dev>
In-Reply-To: <581160@nixpkgs.nixlore.dev>
References: <581160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581160/commits/95aae8e8c23729458f9db120f60a9b3cc7322965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.14-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.13-xanmod1..7.2.14-xanmod1?from_project_id=51590166

(cherry picked from commit ad3351074ef0e95b24456afa7dda87a4118c3e6e)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 6407fa98331b..00fdd762b377 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.13";
-      hash = "sha256-QU+0ri/6caunv5OE9uVbIz/o03vkVT5Sp/0/jIakckw=";
+      version = "7.2.14";
+      hash = "sha256-G1c+7IOkTr+TiMdLo3eIRboiSaWDij0dVb61clH40vY=";
     };
   };
 
