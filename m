From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibjpeg-rle: 2.1.0 -> 2.2.0
Date: Wed, 17 Sep 2025 22:37:34 +0000
Message-ID: <443888.patch.97cc677ad3bf@nixpkgs.nixlore.dev>
In-Reply-To: <443888@nixpkgs.nixlore.dev>
References: <443888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443888/commits/97cc677ad3bf717ceb1e03ecb2dfd3b0b40d2499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibjpeg-rle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-rle/default.nix b/pkgs/development/python-modules/pylibjpeg-rle/default.nix
index 6b167dc4e5d3..250a0ee91c37 100644
--- a/pkgs/development/python-modules/pylibjpeg-rle/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-rle/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "pylibjpeg-rle";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydicom";
     repo = "pylibjpeg-rle";
     tag = "v${version}";
-    hash = "sha256-S9QBZEYfM9cwhwycF9TDpHv44z6fXTu3wBr4ZZHxXR8=";
+    hash = "sha256-hAtseH4akBCKhlWsPGXeQRYUK0BiytFrLFCmeg7nUXY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ZkaDnG7wXQeaefASdsUFxuDKxjLukczyJeUgfG9uIyo=";
+    hash = "sha256-QprjrR/AelrC+6n7uWZicO9QH0OAJCR7DSE1JuQOMCI=";
   };
 
   build-system = [
