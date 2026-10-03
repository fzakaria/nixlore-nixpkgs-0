From: "wrench-exile-legacy" <hello@wrenchd.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: 1.25.0 -> 1.26.0
Date: Sat, 03 Oct 2026 15:01:18 +0000
Message-ID: <569863.patch.327db0c1e068@nixpkgs.nixlore.dev>
In-Reply-To: <569863@nixpkgs.nixlore.dev>
References: <569863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569863/commits/327db0c1e0688ff48699206891863a514033b1b3
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailspring/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index 0ac6ee16af2c..0347978b6283 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -19,13 +19,13 @@
   commandLineArgs ? "",
 }:
 let
-  version = "1.25.0";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "Foundry376";
     repo = "Mailspring";
     tag = version;
-    hash = "sha256-gY8ySpGKTNtQzgtZZTQJ3t6Bq8eWRjNoztUqxDLTI5c=";
+    hash = "sha256-kyiHxhhsQFXggjeiHq6f/PAyOd+l/Kk+tkLY4/aC7GM=";
     fetchSubmodules = true;
   };
 
@@ -41,7 +41,7 @@ let
     pname = "mailspring-app";
     inherit version src patches;
     postPatch = "cd app"; # we don't use sourceRoot so that we don't have to make the patch relative to it
-    npmDepsHash = "sha256-COYGpnxMK+ID7+5I5bkhD/6SvxJxHc3uCKAH74PiFKw=";
+    npmDepsHash = "sha256-Bj41bbICX8mHw0DqzGekjDnain0HGJ3Y5B3aADPV8+0=";
     dontNpmBuild = true;
     env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -67,7 +67,7 @@ buildNpmPackage (finalAttrs: {
   pname = "mailspring";
   inherit version src patches;
 
-  npmDepsHash = "sha256-a4ElX/MIuLcyypgiDDb9pyPjeVJdFMagKN/+ucTkQJs=";
+  npmDepsHash = "sha256-EWXLOGKWPvE42PvpzJL47i0FojoZeVcMkUctuf3/Hnw=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
