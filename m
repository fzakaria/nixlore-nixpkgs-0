From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.usb-protocol: 0.9.1 -> 0.9.2
Date: Wed, 20 Aug 2025 17:53:55 +0000
Message-ID: <435338.patch.9ae82ab59c02@nixpkgs.nixlore.dev>
In-Reply-To: <435338@nixpkgs.nixlore.dev>
References: <435338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435338/commits/9ae82ab59c02f8c862e34d9f40417eadbe104e2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/usb-protocol/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/usb-protocol/default.nix b/pkgs/development/python-modules/usb-protocol/default.nix
index e75884ffa4b3..7d5be391a2dc 100644
--- a/pkgs/development/python-modules/usb-protocol/default.nix
+++ b/pkgs/development/python-modules/usb-protocol/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "usb-protocol";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "greatscottgadgets";
     repo = "python-usb-protocol";
     tag = version;
-    hash = "sha256-CYbXs/SRC1FAVEzfw0gwf6U0qQ9Q34nyuj5yfjHfDn8=";
+    hash = "sha256-lLepd2ja/UBSOARHXVwuCxLCIp0vTpUQBMdR2ovfhq8=";
   };
 
   postPatch = ''
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/greatscottgadgets/python-usb-protocol/releases/tag/${version}";
+    changelog = "https://github.com/greatscottgadgets/python-usb-protocol/releases/tag/${src.tag}";
     description = "Python library providing utilities, data structures, constants, parsers, and tools for working with the USB protocol";
     homepage = "https://github.com/greatscottgadgets/python-usb-protocol";
     license = lib.licenses.bsd3;
