From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_git: 22.0.0-unstable-2026-01-04 -> 22.0.0-unstable-2026-01-11
Date: Mon, 05 Jan 2026 06:41:16 +0000
Message-ID: <477055.patch.9b1d6cb074c9@nixpkgs.nixlore.dev>
In-Reply-To: <477055@nixpkgs.nixlore.dev>
References: <477055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477055/commits/9b1d6cb074c9cca4a6c5812b0e27168867c02848
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 76f09d1e3e95..6afe1faca5d6 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.7".officialRelease.sha256 = "sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=";
     "22.0.0-git".gitRelease = {
-      rev = "ccb47d0fb9d01d44764fa4ca5c6dcf239ab76ed2";
-      rev-version = "22.0.0-unstable-2026-01-04";
-      sha256 = "sha256-leCFbrjyL1RapuQ9uK4vozqIY0uCIYODIE6RR0g47bM=";
+      rev = "dcf8ae80289fd5e343b6ca172073388b6d227b62";
+      rev-version = "22.0.0-unstable-2026-01-11";
+      sha256 = "sha256-7IQ4v4K4onZZ/oBQKUy32LaZ6M7E7N/QIUYdjhOsbqc=";
     };
   }
   // llvmVersions;
