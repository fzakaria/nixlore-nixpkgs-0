From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] mattermost-desktop: 5.13.1 -> 6.0.4
Date: Sun, 01 Feb 2026 07:40:47 +0000
Message-ID: <485860.patch.57fbf429392b@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/57fbf429392be79c60ac01795176e7ca9f2fcbce
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 5b2d568e3733..12cc985b3f44 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildNpmPackage,
-  electron_37,
+  electron_38,
   makeWrapper,
   testers,
   mattermost-desktop,
@@ -10,21 +10,21 @@
 }:
 
 let
-  electron = electron_37;
+  electron = electron_38;
 in
 
 buildNpmPackage rec {
   pname = "mattermost-desktop";
-  version = "5.13.1";
+  version = "6.0.4";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-0SEA5zka7Uv82bFS0vqnzipu0Yhb5EJ/20sBkf150cc=";
+    hash = "sha256-9/HDkcQEyvcflHMk/M4181jT6xUzMUcD5GHRxqfgxSg=";
   };
 
-  npmDepsHash = "sha256-KYaagZBdOSAwb+zefXn1AAe5pIuCKF0enb/rds60Vmc=";
+  npmDepsHash = "sha256-ug7PSLj/AB5krMVJAhCpJHOOKkAootG6oPeMHoW6E0A=";
   npmBuildScript = "build-prod";
   makeCacheWritable = true;
 
