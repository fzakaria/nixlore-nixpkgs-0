From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonschema-rs: 0.46.5 -> 0.56.0
Date: Sun, 28 Jun 2026 23:28:49 +0000
Message-ID: <536480.patch.541cb2b4cc04@nixpkgs.nixlore.dev>
In-Reply-To: <536480@nixpkgs.nixlore.dev>
References: <536480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536480/commits/541cb2b4cc04471d674c7d47b2b6e424eb8450cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonschema-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index 4be27d746133..928627afaf04 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "jsonschema-rs";
-  version = "0.46.5";
+  version = "0.56.0";
 
   pyproject = true;
 
@@ -19,12 +19,12 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "jsonschema_rs";
-    hash = "sha256-hX434HWi2fbyPepYpVmlW2Y9OHmiUhcABLVpBz2rHvM=";
+    hash = "sha256-xRWT4fOtbodNrc9UqBMpLIrOAQH84l8uneYPbHA4xus=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-HnrbyfuKIaYKs3ux8Du/PabPNpNu1v37Qm/5gJM6arw=";
+    hash = "sha256-EdpDCVMOax/wfCgTvgPcDU57h07C0gK8ofFF2x94DyM=";
   };
 
   nativeBuildInputs = with rustPlatform; [
