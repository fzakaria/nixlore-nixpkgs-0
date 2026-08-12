From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] syswatch: remove versionCheckProgramArg
Date: Wed, 12 Aug 2026 07:47:38 +0000
Message-ID: <551775.patch.db34476e4777@nixpkgs.nixlore.dev>
In-Reply-To: <551775@nixpkgs.nixlore.dev>
References: <551775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551775/commits/db34476e47773551f1f805c772cb3005a2027b9a
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syswatch/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sy/syswatch/package.nix b/pkgs/by-name/sy/syswatch/package.nix
index a7ea8ee56d6b..253152d41172 100644
--- a/pkgs/by-name/sy/syswatch/package.nix
+++ b/pkgs/by-name/sy/syswatch/package.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  versionCheckProgramArg = [ "-V" ];
-
   meta = {
     description = "Single-host system diagnostics TUI tool";
     homepage = "https://github.com/matthart1983/syswatch";
