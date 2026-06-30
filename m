From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ark-pixel-font: use default python3
Date: Tue, 30 Jun 2026 16:54:42 +0000
Message-ID: <537126.patch.589869c02f12@nixpkgs.nixlore.dev>
In-Reply-To: <537126@nixpkgs.nixlore.dev>
References: <537126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537126/commits/589869c02f12d462ef92eafb0b614029475566ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ark-pixel-font/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ark-pixel-font/package.nix b/pkgs/by-name/ar/ark-pixel-font/package.nix
index d9d7734f12a6..e458a9c6ca95 100644
--- a/pkgs/by-name/ar/ark-pixel-font/package.nix
+++ b/pkgs/by-name/ar/ark-pixel-font/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  python312Packages,
+  python3Packages,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-python312Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "ark-pixel-font";
   version = "2025.08.24";
   pyproject = false;
@@ -17,7 +17,7 @@ python312Packages.buildPythonApplication rec {
     hash = "sha256-kxct994UmZhJBMlXZmayN24eiKqeG9T7GdyfsjBYpn0=";
   };
 
-  dependencies = with python312Packages; [
+  dependencies = with python3Packages; [
     pixel-font-builder
     pixel-font-knife
     unidata-blocks
