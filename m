From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywaze: 1.1.0 -> 1.1.1
Date: Wed, 26 Nov 2025 22:17:15 +0000
Message-ID: <465405.patch.f31dc7121369@nixpkgs.nixlore.dev>
In-Reply-To: <465405@nixpkgs.nixlore.dev>
References: <465405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465405/commits/f31dc7121369e954b49da78c95be4a2d2e8c64b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywaze/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywaze/default.nix b/pkgs/development/python-modules/pywaze/default.nix
index 625c1f4d3b7f..1f705dd3a68f 100644
--- a/pkgs/development/python-modules/pywaze/default.nix
+++ b/pkgs/development/python-modules/pywaze/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pywaze";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "eifinger";
     repo = "pywaze";
     tag = "v${version}";
-    hash = "sha256-XE+VdxUjq8KBSIU6rUlBweKEkZD3gqJuy9J4u9JVy7Q=";
+    hash = "sha256-INjVspha4AbxKPMQtL/4BUavFisrQXUGofZ3nuz39UU=";
   };
 
   build-system = [ hatchling ];
