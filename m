From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-03-15 -> 23.0.0-unstable-2026-03-22
Date: Mon, 23 Mar 2026 05:52:35 +0000
Message-ID: <502417.patch.3d72d0828887@nixpkgs.nixlore.dev>
In-Reply-To: <502417@nixpkgs.nixlore.dev>
References: <502417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502417/commits/3d72d0828887b836b41d9c6d186d4edaf25d797a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 4dd2e20ca4c8..994e8bd95282 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.0-rc3".officialRelease.sha256 = "sha256-vGG7lDdDFW427lS384Bl7Pt9QFgK1XVxLmtm878xmxU=";
     "23.0.0-git".gitRelease = {
-      rev = "696e82db339ce6dc907378bd977ec7857cc892e9";
-      rev-version = "23.0.0-unstable-2026-03-15";
-      sha256 = "sha256-rX5GMsPJcKLkePHryT+Ru3X0S6BzM71uRoKT1ftmnO4=";
+      rev = "c911b8492374942bf4cfe35411e90a35d3837f6a";
+      rev-version = "23.0.0-unstable-2026-03-22";
+      sha256 = "sha256-LrA705BjLHt8U2qazT6+tOLglxNxTbwiCdTkYYIzIfU=";
     };
   }
   // llvmVersions;
