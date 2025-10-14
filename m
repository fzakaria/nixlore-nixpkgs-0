From: "sohang" <sohang.lal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebrowser: 2.42.5 -> 2.44.0
Date: Tue, 14 Oct 2025 09:56:01 +0000
Message-ID: <451917.patch.c773af8b5fc3@nixpkgs.nixlore.dev>
In-Reply-To: <451917@nixpkgs.nixlore.dev>
References: <451917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451917/commits/c773af8b5fc3bd6f0a0f2c81cfcc1a2bf25c9a9e
X-GitHub-Login: sohanglal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 6322707f1ef9..0836c8308748 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -7,9 +7,8 @@
   nix-update-script,
   nixosTests,
 }:
-
 let
-  version = "2.42.5";
+  version = "2.44.0";
 
   pnpm = pnpm_9;
 
@@ -17,7 +16,7 @@ let
     owner = "filebrowser";
     repo = "filebrowser";
     rev = "v${version}";
-    hash = "sha256-6AZwWdYQlaQ30Q5ohi9ovlUJZZ+u7Wqc5mfRW/3t7Zs=";
+    hash = "sha256-j7V1POuF6cFpnq6UgBseHe6GxypOoj2rYrN6k2nIF8w=";
   };
 
   frontend = buildNpmPackage rec {
@@ -37,7 +36,7 @@ let
         sourceRoot
         ;
       fetcherVersion = 2;
-      hash = "sha256-uGEw6Wt6hXEcYQzXYzfgo3fcCX7Hj39bLHsT1rsGy74=";
+      hash = "sha256-3n44BGJLdQR6uBSF09oyUzJm35/S3/ZEyZh4Wxqlfiw=";
     };
 
     installPhase = ''
@@ -49,7 +48,6 @@ let
       runHook postInstall
     '';
   };
-
 in
 buildGoModule {
   pname = "filebrowser";
