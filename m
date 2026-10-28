From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.5.1 -> 2.5.4
Date: Wed, 28 Oct 2026 15:57:56 +0000
Message-ID: <580105.patch.598ea09dc5f4@nixpkgs.nixlore.dev>
In-Reply-To: <580105@nixpkgs.nixlore.dev>
References: <580105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580105/commits/598ea09dc5f4531468255678f255b9e1eb2574f3
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/2.5.1...2.5.4

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/2.5.4
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index fd8089cc6a02..90fe6b5064ce 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -17,6 +17,7 @@
   ninja,
   nix-update-script,
   python3Packages,
+  pciutils,
   umu-launcher,
   wrapGAppsHook4,
   xdg-utils,
@@ -24,14 +25,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.5.1";
+  version = "2.5.4";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-ggYvbiiPCrsd+VwvV00TcUqAlfGjGKl+H2NMk42RnVc=";
+    hash = "sha256-tDOum8u9GZsTmj1DzcByYoSkmzjAB3xOCdLfkboUClE=";
   };
 
   nativeBuildInputs = [
@@ -85,6 +86,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
           gawk
           gnugrep
           icoextract
+          pciutils
           umu-launcher
           xdg-utils
         ]
