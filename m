From: "Tiago Castro" <tiagolobocastro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] p3x-onenote: drop unsupported armv7l
Date: Sat, 02 May 2026 00:09:07 +0000
Message-ID: <515671.patch.6f7c4c76fd4d@nixpkgs.nixlore.dev>
In-Reply-To: <515671@nixpkgs.nixlore.dev>
References: <515671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515671/commits/6f7c4c76fd4dc9bf79e07f746313e5d8d889f328
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

armv7l is no longer supported by the package from v2026.4.112

Signed-off-by: Tiago Castro <tiagolobocastro@gmail.com>
---
 pkgs/by-name/p3/p3x-onenote/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
index 3ed251572bca..3e4af44d2cfd 100644
--- a/pkgs/by-name/p3/p3x-onenote/package.nix
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -13,7 +13,6 @@ let
   plat =
     {
       aarch64-linux = "-arm64";
-      armv7l-linux = "-armv7l";
       x86_64-linux = "";
     }
     .${stdenv.hostPlatform.system};
@@ -21,7 +20,6 @@ let
   hash =
     {
       aarch64-linux = "sha256-sfnRzY+1flUdIM1ey9u00j9eiDa4u5bY/f3fupV+FKM=";
-      armv7l-linux = "sha256-ZnFSJE1VmvqSKZHBsMtvBbypsbY35z9X5T4bYT0DytU=";
       x86_64-linux = "sha256-lgZjVVBWPloqMWX0oryNB0lxgmJCBqC7pp0AjeUMjQM=";
     }
     .${stdenv.hostPlatform.system};
@@ -58,7 +56,6 @@ appimageTools.wrapType2 {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
-      "armv7l-linux"
     ];
     mainProgram = "p3x-onenote";
   };
