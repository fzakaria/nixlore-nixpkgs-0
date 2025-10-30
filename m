From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] stardust-xr-*: set platforms to unix, not linux
Date: Thu, 30 Oct 2025 15:52:36 +0000
Message-ID: <457027.patch.2f1b44343498@nixpkgs.nixlore.dev>
In-Reply-To: <457027@nixpkgs.nixlore.dev>
References: <457027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457027/commits/2f1b443434983865193b9eedb5a5fc58f021b056
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK there is nothing stopping stardust from working on BSD
---
 pkgs/by-name/st/stardust-xr-atmosphere/package.nix | 2 +-
 pkgs/by-name/st/stardust-xr-flatland/package.nix   | 2 +-
 pkgs/by-name/st/stardust-xr-gravity/package.nix    | 2 +-
 pkgs/by-name/st/stardust-xr-protostar/package.nix  | 2 +-
 pkgs/by-name/st/stardust-xr-server/package.nix     | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index bb8ac5ba67e6..c09dca12e65d 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -37,6 +37,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     mainProgram = "atmosphere";
     teams = with lib.teams; [ stardust-xr ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/st/stardust-xr-flatland/package.nix b/pkgs/by-name/st/stardust-xr-flatland/package.nix
index 803ba5f7dde5..805f31d76b87 100644
--- a/pkgs/by-name/st/stardust-xr-flatland/package.nix
+++ b/pkgs/by-name/st/stardust-xr-flatland/package.nix
@@ -30,6 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "flatland";
     teams = with lib.teams; [ stardust-xr ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index 5164eed4a06b..bf1e25fbbb36 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -28,6 +28,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     mainProgram = "gravity";
     teams = with lib.teams; [ stardust-xr ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index 8626fdebf795..361b607260a8 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -48,6 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://stardustxr.org";
     license = lib.licenses.mit;
     teams = with lib.teams; [ stardust-xr ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index 4af3bb174c45..9dc11bb8123a 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -76,6 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "stardust-xr-server";
     teams = with lib.teams; [ stardust-xr ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
