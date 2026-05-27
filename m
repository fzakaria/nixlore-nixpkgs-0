From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.usb-devices: 0.4.5 -> 0.5.0
Date: Wed, 27 May 2026 09:38:05 +0000
Message-ID: <524760.patch.c96ed3e10129@nixpkgs.nixlore.dev>
In-Reply-To: <524760@nixpkgs.nixlore.dev>
References: <524760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524760/commits/c96ed3e10129a7b8c3618d7273918827315006cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/usb-devices/compare/v0.4.5...v0.5.0

Changelog: https://github.com/Bluetooth-Devices/usb-devices/blob/v0.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/usb-devices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/usb-devices/default.nix b/pkgs/development/python-modules/usb-devices/default.nix
index e1136fc6bc2d..7a1ca10fbc53 100644
--- a/pkgs/development/python-modules/usb-devices/default.nix
+++ b/pkgs/development/python-modules/usb-devices/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "usb-devices";
-  version = "0.4.5";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "usb-devices";
     tag = "v${version}";
-    hash = "sha256-Nfdl5oRIdOfAo5PFAJJpadRyu2zeEkmYzxDQxbvpt6c=";
+    hash = "sha256-yipxw+O8Cc5F1qlhgAFucO5mkycp/XxD6xwRUIfmpuo=";
   };
 
   nativeBuildInputs = [ poetry-core ];
