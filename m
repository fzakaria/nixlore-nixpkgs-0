From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-03-22 -> 23.0.0-unstable-2026-03-29
Date: Mon, 30 Mar 2026 13:42:47 +0000
Message-ID: <505005.patch.e0c5925073a8@nixpkgs.nixlore.dev>
In-Reply-To: <505005@nixpkgs.nixlore.dev>
References: <505005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505005/commits/e0c5925073a8aa833ba9d4ae59eca041b1d666e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8ab81d7b593124827b289c79fa9330c8922415a)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 2e9cedef07ff..0d42cb1bff52 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.7".officialRelease.sha256 = "sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=";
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
