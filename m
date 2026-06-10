From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipekit: 6.65.5 -> 8.6.1
Date: Wed, 10 Jun 2026 03:33:24 +0000
Message-ID: <530202.patch.a6dc50608536@nixpkgs.nixlore.dev>
In-Reply-To: <530202@nixpkgs.nixlore.dev>
References: <530202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530202/commits/a6dc50608536850e233865674adbcb5844685dd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipekit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipekit/package.nix b/pkgs/by-name/pi/pipekit/package.nix
index e8ed65f77828..1c00dcd16571 100644
--- a/pkgs/by-name/pi/pipekit/package.nix
+++ b/pkgs/by-name/pi/pipekit/package.nix
@@ -10,7 +10,7 @@ let
   sources = {
     "x86_64-linux" = {
       suffix = "linux_amd64";
-      hash = "sha256-3TTVSCZcsUVfNzC9hWn0OLytMAOxL39f5IlqCReCw7g=";
+      hash = "sha256-pSiV0Ue7HXb2KD0yJx3o2JB1aXXR4lIU1GUUSwbmNew=";
     };
     "aarch64-linux" = {
       suffix = "linux_arm64";
@@ -22,7 +22,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pipekit";
-  version = "6.65.5";
+  version = "8.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
