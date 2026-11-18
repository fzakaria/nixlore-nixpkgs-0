From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfreebuds: 0.18.0 -> 0.18.1
Date: Wed, 18 Nov 2026 16:31:23 +0000
Message-ID: <589985.patch.47261e127aaa@nixpkgs.nixlore.dev>
In-Reply-To: <589985@nixpkgs.nixlore.dev>
References: <589985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589985/commits/47261e127aaa8f97d1fce2d3789f24944082d7b7
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/op/openfreebuds/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
index 2d9daa41a5d2..ad132125e625 100644
--- a/pkgs/by-name/op/openfreebuds/package.nix
+++ b/pkgs/by-name/op/openfreebuds/package.nix
@@ -8,13 +8,13 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "openfreebuds";
-  version = "0.18.0";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "melianmiko";
     repo = "OpenFreebuds";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wl+peoklWEC/k99ZfPACvM0HvgTtvbHCXqdwKOAv7Bg=";
+    hash = "sha256-OSFYe3IZXyVy+bJZbGmmDIrLS0EtdsHrJkvgMoEPYNE=";
   };
 
   pyproject = true;
@@ -51,6 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     psutil
     pynput
     pyqt6
+    pyyaml
     qasync
   ];
 
