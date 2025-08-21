From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.atopile: 0.11.2 -> 0.11.6
Date: Thu, 21 Aug 2025 21:23:58 +0000
Message-ID: <435668.patch.b776125e4a5c@nixpkgs.nixlore.dev>
In-Reply-To: <435668@nixpkgs.nixlore.dev>
References: <435668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435668/commits/b776125e4a5cd1f95f5d8d5cc86aa73045cee143
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/atopile/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index bd56c72be50c..8d0f59bd66c6 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -61,7 +61,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.11.2";
+  version = "0.11.6";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -70,7 +70,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-JczlQulHlViV9pg0uPXd9Boagp74VBdZ1UMDXh2c3DA=";
+    hash = "sha256-UIS9ZyvsXOqgHBHIMLAfoVFGw59wZb7vgddUJ4yCf7k=";
   };
 
   build-system = [
@@ -185,6 +185,8 @@ buildPythonPackage rec {
     "test_performance_mifs_bus_params"
     "test_resistor"
     "test_reserved_attrs"
+    "test_examples_build"
+    "test_net_names_deterministic"
     # requires internet
     "test_simple_pick"
     "test_simple_negative_pick"
@@ -192,14 +194,6 @@ buildPythonPackage rec {
     "test_jlcpcb_pick_capacitor"
     "test_regression_rp2040_usb_diffpair_full"
     "test_model_translations"
-    # type error
-    "test_alternate_trait_constructor_with_params"
-    "test_parameterised_trait_with_params"
-    "test_trait_alternate_constructor_precedence"
-    "test_trait_template_enum"
-    "test_trait_template_enum_invalid"
-    # failure
-    "test_solve_voltage_divider_complex"
   ];
 
   # in order to use pytest marker, we need to use ppytestFlagsArray
