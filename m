From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] linux_xanmod_latest: 7.2.14 -> 7.2.15
Date: Sat, 07 Nov 2026 17:47:57 +0000
Message-ID: <584605.patch.781e4aeac88a@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/781e4aeac88a07f8301fa9e4f6b99ce5711272cf
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/7.2/ChangeLog-7.2.15-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/7.2.14-xanmod1..7.2.15-xanmod1?from_project_id=51590166

(cherry picked from commit dfbffdb9f2acf659da75713eaa978eed464352d8)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 00fdd762b377..9b5f1da4dc2c 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "7.2.14";
-      hash = "sha256-G1c+7IOkTr+TiMdLo3eIRboiSaWDij0dVb61clH40vY=";
+      version = "7.2.15";
+      hash = "sha256-rlJRczikcFlarexiX0ByhWt08IONMtBQlq2Tqo5Atso=";
     };
   };
 
