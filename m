From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux_xanmod_latest: 6.17.8 -> 6.17.9
Date: Tue, 25 Nov 2025 12:01:18 +0000
Message-ID: <464912.patch.0b399e4900b4@nixpkgs.nixlore.dev>
In-Reply-To: <464912@nixpkgs.nixlore.dev>
References: <464912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464912/commits/0b399e4900b4d8eb2eb49d414023e3dfc2c5688d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://dl.xanmod.org/changelog/6.17/ChangeLog-6.17.9-xanmod1.gz
- Diff: https://gitlab.com/xanmod/linux/-/compare/6.17.8-xanmod1..6.17.9-xanmod1?from_project_id=51590166

(cherry picked from commit bf9d8fe36e1bcdb8a7ec66e1b409cb1deb007e3a)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index cf22de1b0430..4150a1ecda11 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -21,8 +21,8 @@ let
     };
     # ./update-xanmod.sh main
     main = {
-      version = "6.17.8";
-      hash = "sha256-8HAyUCm7ld7N/P4lsstm32wF1tXKMWKh7LpaeNMnUmk=";
+      version = "6.17.9";
+      hash = "sha256-M0M8jEflWgGMSUqQ2oEePISaYR5UIJbGrSmphCTIKYI=";
     };
   };
 
