From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonschema-rs: 0.61.2 -> 0.63.2
Date: Sun, 29 Nov 2026 06:25:34 +0000
Message-ID: <594911.patch.90c7eb9c912c@nixpkgs.nixlore.dev>
In-Reply-To: <594911@nixpkgs.nixlore.dev>
References: <594911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594911/commits/90c7eb9c912c5f2967b0b51ec3c9cbb02d7864a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonschema-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index e83746dfb656..2a3c1f9c7752 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "jsonschema-rs";
-  version = "0.61.2";
+  version = "0.63.2";
 
   pyproject = true;
 
@@ -21,12 +21,12 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "jsonschema_rs";
-    hash = "sha256-jqI2STRQwBPwldXU2dO45W+gFT+zBRB/mnE06ha89Ws=";
+    hash = "sha256-lYJX9ISBasDCL8Git79eGfFyR7aHt+kBkRFJlZYOl2g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-nNu8ZJGRXyQ6I0INfKDWo7u/t9O0qrb//TRk0rfr0dQ=";
+    hash = "sha256-jRP4HoSLetcfHc2L4AQU6/cTbothoM0cJqKAhmk9U78=";
   };
 
   nativeBuildInputs = with rustPlatform; [
