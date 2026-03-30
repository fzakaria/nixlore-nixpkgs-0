From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-03-22 -> 23.0.0-unstable-2026-03-29
Date: Mon, 30 Mar 2026 04:14:30 +0000
Message-ID: <504883.patch.e8ab81d7b593@nixpkgs.nixlore.dev>
In-Reply-To: <504883@nixpkgs.nixlore.dev>
References: <504883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504883/commits/e8ab81d7b593124827b289c79fa9330c8922415a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 9b5338a5772e..345de596db00 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.2".officialRelease.sha256 = "sha256-z6YcxgDd3F3JwfU5Y/wMw5MK+ZPISI3KLwHwUaraTuw=";
     "23.0.0-git".gitRelease = {
-      rev = "c911b8492374942bf4cfe35411e90a35d3837f6a";
-      rev-version = "23.0.0-unstable-2026-03-22";
-      sha256 = "sha256-LrA705BjLHt8U2qazT6+tOLglxNxTbwiCdTkYYIzIfU=";
+      rev = "3e015b89e8bd9c71f6bb1cf38747d2862f5d5a3d";
+      rev-version = "23.0.0-unstable-2026-03-29";
+      sha256 = "sha256-sCyBinGy0kytpxK39OxiOrWMS3UPOHOxxwtm02vIIPk=";
     };
   }
   // llvmVersions;
