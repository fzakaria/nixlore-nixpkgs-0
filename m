From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.libusb-package: 1.0.26.3 -> 1.0.30.0
Date: Tue, 17 Nov 2026 09:42:46 +0000
Message-ID: <589427.patch.066b494bcd08@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/066b494bcd083a1bd79f87e0822c20bada1de50a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyocd/libusb-package/releases/tag/v1.0.30.0
---
 pkgs/development/python-modules/libusb-package/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
index 7726d6013387..506474bd6860 100644
--- a/pkgs/development/python-modules/libusb-package/default.nix
+++ b/pkgs/development/python-modules/libusb-package/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "libusb-package";
-  version = "1.0.26.3";
+  version = "1.0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyocd";
     repo = "libusb-package";
     tag = "v${version}";
-    hash = "sha256-4zTyaidpSlledTcEztWzRgwj43oNV7xWrhMXCE9Qz3k=";
+    hash = "sha256-/Q1VovC2864Xu+LidL72Rh/FfyZqSJ8m21WS+FBkOrU=";
   };
 
   patches = [
