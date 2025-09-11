From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.habluetooth: 5.3.0 -> 5.6.2
Date: Thu, 11 Sep 2025 21:14:45 +0000
Message-ID: <442193.patch.2e52f0f6fc8d@nixpkgs.nixlore.dev>
In-Reply-To: <442193@nixpkgs.nixlore.dev>
References: <442193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442193/commits/2e52f0f6fc8d86da9dfbddd03ee071adb8d96699
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Bluetooth-Devices/habluetooth/blob/v5.6.2/CHANGELOG.md
---
 pkgs/development/python-modules/habluetooth/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/habluetooth/default.nix b/pkgs/development/python-modules/habluetooth/default.nix
index 80bf0676e230..4c5e757c7225 100644
--- a/pkgs/development/python-modules/habluetooth/default.nix
+++ b/pkgs/development/python-modules/habluetooth/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "habluetooth";
-  version = "5.3.0";
+  version = "5.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -30,14 +30,9 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "habluetooth";
     tag = "v${version}";
-    hash = "sha256-9T6GvNHHxOpoPkN1Blyd/ErqYFei5UcaKQbd5gog6qM=";
+    hash = "sha256-i3/J8Shl0HjJjqO7F9/j/7rHszODD/gAqnFkAzchYXs=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'Cython>=3,<3.1' 'Cython'
-  '';
-
   build-system = [
     cython
     poetry-core
