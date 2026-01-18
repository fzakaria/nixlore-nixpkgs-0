From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 22.0.0-unstable-2025-12-28 -> 22.0.0-unstable-2026-01-04
Date: Sun, 18 Jan 2026 19:07:56 +0000
Message-ID: <481394.patch.35910039344f@nixpkgs.nixlore.dev>
In-Reply-To: <481394@nixpkgs.nixlore.dev>
References: <481394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481394/commits/35910039344fbf844c54293d51b0674a84397a20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28ff74f0b64bd0ecc6723a6dca939901abc134fa)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 1e4f24cbc83f..76f09d1e3e95 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.7".officialRelease.sha256 = "sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=";
     "22.0.0-git".gitRelease = {
-      rev = "2c72af88213c0f9c507d9c8b34a39de8173a6fcc";
-      rev-version = "22.0.0-unstable-2025-12-28";
-      sha256 = "sha256-R7WcZLas5+a4gUDzG0EBLL1S56PvUBZM6c91nYhmEsQ=";
+      rev = "ccb47d0fb9d01d44764fa4ca5c6dcf239ab76ed2";
+      rev-version = "22.0.0-unstable-2026-01-04";
+      sha256 = "sha256-leCFbrjyL1RapuQ9uK4vozqIY0uCIYODIE6RR0g47bM=";
     };
   }
   // llvmVersions;
