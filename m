From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] diskwatch: remove versionCheckProgramArg
Date: Wed, 12 Aug 2026 07:47:42 +0000
Message-ID: <551775.patch.ac323b9eb266@nixpkgs.nixlore.dev>
In-Reply-To: <551775@nixpkgs.nixlore.dev>
References: <551775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551775/commits/ac323b9eb266c72d32d220ecfa12435406412aae
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskwatch/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
index e1320f9fdc5c..0831b0de583a 100644
--- a/pkgs/by-name/di/diskwatch/package.nix
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  versionCheckProgramArg = [ "-V" ];
-
   meta = {
     description = "Single-host, read-only disk diagnostics TUI";
     homepage = "https://github.com/matthart1983/diskwatch";
