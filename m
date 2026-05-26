From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.habluetooth: 6.7.4 -> 6.7.8
Date: Tue, 26 May 2026 10:11:25 +0000
Message-ID: <524400.patch.57d2ae448395@nixpkgs.nixlore.dev>
In-Reply-To: <524400@nixpkgs.nixlore.dev>
References: <524400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524400/commits/57d2ae448395b759e759c4350423f72a43680977
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/habluetooth/compare/v6.7.4...v6.7.8

Changelog: https://github.com/Bluetooth-Devices/habluetooth/blob/v6.7.8/CHANGELOG.md
---
 pkgs/development/python-modules/habluetooth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/habluetooth/default.nix b/pkgs/development/python-modules/habluetooth/default.nix
index 2ea0d1e03bc5..ee45451e1f65 100644
--- a/pkgs/development/python-modules/habluetooth/default.nix
+++ b/pkgs/development/python-modules/habluetooth/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "habluetooth";
-  version = "6.7.4";
+  version = "6.7.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "habluetooth";
     tag = "v${version}";
-    hash = "sha256-mvyFBp7+YfXzSl02C2fPUnZh4ABu7V9wFlqSXLa1EBc=";
+    hash = "sha256-gAOx18KRX/4Kctdsaim4cTbpEqKMUexpTZLLCO+dcxE=";
   };
 
   build-system = [
