From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] llvmPackages_git: 22.0.0-unstable-2025-12-07 -> 22.0.0-unstable-2025-12-14
Date: Mon, 29 Dec 2025 15:53:54 +0000
Message-ID: <475081.patch.bdae6081e8de@nixpkgs.nixlore.dev>
In-Reply-To: <475081@nixpkgs.nixlore.dev>
References: <475081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475081/commits/bdae6081e8de4ba70ad9ec9947551e04ec2c7a7c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71a1699adb7a72db2433c00bd7d818dd2d2a19da)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 4308fb737d6a..ad4c42001410 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "fc92e4dec9a6dfcb4fb77d863d0bf1dbc53033e5";
-      rev-version = "22.0.0-unstable-2025-12-07";
-      sha256 = "sha256-ntcaJgSG22tIDTBUVEwx+6ksQrWR6YHDwbUOls06JEE=";
+      rev = "8f51da369e6e7f13bea941e61b4b2c5fa81216f5";
+      rev-version = "22.0.0-unstable-2025-12-14";
+      sha256 = "sha256-9om/PWp+cjMRP+2LVhC1xCczmabNenebEMDbOytyhUA=";
     };
   }
   // llvmVersions;
