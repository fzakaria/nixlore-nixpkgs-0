From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-03-02 -> 23.0.0-unstable-2026-03-15
Date: Mon, 16 Mar 2026 04:54:38 +0000
Message-ID: <500301.patch.4bd7a7855fa3@nixpkgs.nixlore.dev>
In-Reply-To: <500301@nixpkgs.nixlore.dev>
References: <500301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500301/commits/4bd7a7855fa37305ab478fe873bf8854ae857ac2
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 32daa28bbe57..4dd2e20ca4c8 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.0-rc3".officialRelease.sha256 = "sha256-vGG7lDdDFW427lS384Bl7Pt9QFgK1XVxLmtm878xmxU=";
     "23.0.0-git".gitRelease = {
-      rev = "0704b68a027a84863bbdc654df1e2989b4de3ab7";
-      rev-version = "23.0.0-unstable-2026-03-02";
-      sha256 = "sha256-kOA9DNn3v/LOwrY/cMag3FLeRGdVBnZQoYtw4EwocoU=";
+      rev = "696e82db339ce6dc907378bd977ec7857cc892e9";
+      rev-version = "23.0.0-unstable-2026-03-15";
+      sha256 = "sha256-rX5GMsPJcKLkePHryT+Ru3X0S6BzM71uRoKT1ftmnO4=";
     };
   }
   // llvmVersions;
