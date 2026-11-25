From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.habluetooth: 7.1.2 -> 7.1.3
Date: Wed, 25 Nov 2026 11:35:37 +0000
Message-ID: <593004.patch.ad190d708a31@nixpkgs.nixlore.dev>
In-Reply-To: <593004@nixpkgs.nixlore.dev>
References: <593004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593004/commits/ad190d708a31b5ae3cbcc8234b4d6a351a225a70
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/habluetooth/compare/v7.1.2...v7.1.3

Changelog: https://github.com/Bluetooth-Devices/habluetooth/blob/v7.1.3/CHANGELOG.md
---
 pkgs/development/python-modules/habluetooth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/habluetooth/default.nix b/pkgs/development/python-modules/habluetooth/default.nix
index 1587c7f142c6..415d5ee73500 100644
--- a/pkgs/development/python-modules/habluetooth/default.nix
+++ b/pkgs/development/python-modules/habluetooth/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "habluetooth";
-  version = "7.1.2";
+  version = "7.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "habluetooth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Udmc4FzKlVbmsNz/6NoFMuj8tv23fdRoPnOEmLhaO48=";
+    hash = "sha256-63QiwNOg72lIz43lH23bN6LQoVR076JCQXCg+vY421k=";
   };
 
   build-system = [
