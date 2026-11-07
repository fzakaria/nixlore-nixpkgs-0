From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: 1.26.0 -> 1.26.2
Date: Sat, 07 Nov 2026 09:35:52 +0000
Message-ID: <584354.patch.4491dd9a80d4@nixpkgs.nixlore.dev>
In-Reply-To: <584354@nixpkgs.nixlore.dev>
References: <584354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584354/commits/4491dd9a80d4c57e8138b2cd42d540c176f9bed1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailspring/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index 0347978b6283..a017cb6ca462 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -19,13 +19,13 @@
   commandLineArgs ? "",
 }:
 let
-  version = "1.26.0";
+  version = "1.26.2";
 
   src = fetchFromGitHub {
     owner = "Foundry376";
     repo = "Mailspring";
     tag = version;
-    hash = "sha256-kyiHxhhsQFXggjeiHq6f/PAyOd+l/Kk+tkLY4/aC7GM=";
+    hash = "sha256-juSvarPaDtFU8CElFzFvgqck64CB1l/W+IC41bU3AtY=";
     fetchSubmodules = true;
   };
 
@@ -41,7 +41,7 @@ let
     pname = "mailspring-app";
     inherit version src patches;
     postPatch = "cd app"; # we don't use sourceRoot so that we don't have to make the patch relative to it
-    npmDepsHash = "sha256-Bj41bbICX8mHw0DqzGekjDnain0HGJ3Y5B3aADPV8+0=";
+    npmDepsHash = "sha256-HxV91J+m5i47OhaqLbvQ/5YAGTCLcLIxTR4Zv0hyAks=";
     dontNpmBuild = true;
     env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
@@ -67,7 +67,7 @@ buildNpmPackage (finalAttrs: {
   pname = "mailspring";
   inherit version src patches;
 
-  npmDepsHash = "sha256-EWXLOGKWPvE42PvpzJL47i0FojoZeVcMkUctuf3/Hnw=";
+  npmDepsHash = "sha256-XRyhz1hdiohotxHDDXtmLmUgGpdKqE8JQ1drZRKrtrQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
