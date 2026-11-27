From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myman: remove updateScript
Date: Fri, 27 Nov 2026 04:48:34 +0000
Message-ID: <593967.patch.645ef3a2a4c7@nixpkgs.nixlore.dev>
In-Reply-To: <593967@nixpkgs.nixlore.dev>
References: <593967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593967/commits/645ef3a2a4c74b10f656da2adafdc7c0497b61b5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/my/myman/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
index fee2e7f952f2..a5e797a0fd04 100644
--- a/pkgs/by-name/my/myman/package.nix
+++ b/pkgs/by-name/my/myman/package.nix
@@ -5,7 +5,6 @@
   groff,
   mandoc,
   ncurses,
-  nix-update-script,
   util-linux,
   versionCheckHook,
 }:
@@ -46,8 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Text-mode videogame inspired by Namco's Pac-Man";
     homepage = "https://myman.sourceforge.io/";
