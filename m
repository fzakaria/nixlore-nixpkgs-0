From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: remove unused systemd dependency
Date: Wed, 13 May 2026 20:32:04 +0000
Message-ID: <519904.patch.12046cc453a3@nixpkgs.nixlore.dev>
In-Reply-To: <519904@nixpkgs.nixlore.dev>
References: <519904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519904/commits/12046cc453a3870d9b05aeddb67da062580e68e7
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyd/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ke/keyd/package.nix b/pkgs/by-name/ke/keyd/package.nix
index 3faaee367268..7eeb3ad62f87 100644
--- a/pkgs/by-name/ke/keyd/package.nix
+++ b/pkgs/by-name/ke/keyd/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  systemd,
   runtimeShell,
   python3Packages,
   nixosTests,
@@ -54,8 +53,6 @@ stdenv.mkDerivation {
 
   installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
-  buildInputs = [ systemd ];
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
