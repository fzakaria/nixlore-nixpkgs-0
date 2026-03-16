From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.19.7 -> 6.19.8
Date: Mon, 16 Mar 2026 12:59:11 +0000
Message-ID: <500397.patch.3dfc4ceca6ae@nixpkgs.nixlore.dev>
In-Reply-To: <500397@nixpkgs.nixlore.dev>
References: <500397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500397/commits/3dfc4ceca6aedc82fe2b8215e91d830e3040fe2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.19/ChangeLog-6.19.8-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.19.7-xanmod1..6.19.8-xanmod1?from_project_id=51590166

(cherry picked from commit c1ac274682cfd9a6becc368decbc470a3eb136bf)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index ad031157c2d6..4fe05092bdf1 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.19.7";
-      hash = "sha256-I0bv4r08pUuhjJR1ksti2vDqzq2tZdNcaD24kDBLssk=";
+      version = "6.19.8";
+      hash = "sha256-Ay3tWPDz//Pnaam0EjqvVOM3zxSFTby0YxdWBW1a4es=";
     };
   };
 
