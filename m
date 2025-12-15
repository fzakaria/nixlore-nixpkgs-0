From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-12-07 -> 22.0.0-unstable-2025-12-14
Date: Mon, 15 Dec 2025 06:20:18 +0000
Message-ID: <470934.patch.71a1699adb7a@nixpkgs.nixlore.dev>
In-Reply-To: <470934@nixpkgs.nixlore.dev>
References: <470934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470934/commits/71a1699adb7a72db2433c00bd7d818dd2d2a19da
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index a80d04635331..0fee751cc771 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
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
