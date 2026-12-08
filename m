From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] filen-desktop: 3.0.53 -> 3.0.55
Date: Tue, 08 Dec 2026 03:50:06 +0000
Message-ID: <599058.patch.4ebfe6531b82@nixpkgs.nixlore.dev>
In-Reply-To: <599058@nixpkgs.nixlore.dev>
References: <599058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599058/commits/4ebfe6531b82468d253a5f4b118a381f3c5673e2
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 0632b917c0c5..eec76b5634f3 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -16,7 +16,7 @@
 }:
 let
   packageName = "filen-desktop";
-  packageVersion = "3.0.53";
+  packageVersion = "3.0.55";
   desktopName = "Filen Desktop";
   appName = "Filen";
   rcloneArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
@@ -50,10 +50,10 @@ buildNpmPackage {
     owner = "FilenCloudDienste";
     repo = packageName;
     rev = "v${packageVersion}";
-    hash = "sha256-uWh9/HOqSlin5kgVErLjRMHBZFY+eNxkKDKk4/AGUdg=";
+    hash = "sha256-c6MUwGcE7ZZZUsGoHOc90F3iav8xHoMwF5JGhMvZHKo=";
   };
 
-  npmDepsHash = "sha256-sUQSt6e8UpipNm+BaeVbY8/v7fp3tUPhGXPbEVKH6a0";
+  npmDepsHash = "sha256-/4cBOcySnCFadJxNOgB4DOBDAh43+lvcmOIecj3z7YQ=";
 
   nativeBuildInputs = [
     pkg-config
@@ -78,7 +78,7 @@ buildNpmPackage {
   postPatch = ''
     # use electron version supplied by nixpkgs.
     substituteInPlace package.json \
-      --replace-fail '"electron": "^43.0.0"' '"electron": "*"'
+      --replace-fail '"electron": "^43.8.12"' '"electron": "*"'
 
     # only package rclone for host architecture
     substituteInPlace build/afterPack.js \
