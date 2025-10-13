From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.cbor2: 5.6.5 -> 5.7.0
Date: Mon, 13 Oct 2025 12:04:16 +0000
Message-ID: <451653.patch.d5021cf61afa@nixpkgs.nixlore.dev>
In-Reply-To: <451653@nixpkgs.nixlore.dev>
References: <451653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451653/commits/d5021cf61afa74fe0d159e606832e7f23e289f6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/agronholm/cbor2/releases/tag/5.7.0
---
 pkgs/development/python-modules/cbor2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index a9fd9152666e..1f9ee232ebea 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "cbor2";
-  version = "5.6.5";
+  version = "5.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-toKCBnfuHbukX32hGJjScg+S4Gvjas7CkIZ9Xr89fgk=";
+    hash = "sha256-P22EP0200OxQHEZFPCKk++uxq/tbdA4byrNMYVzXQGs=";
   };
 
   build-system = [
