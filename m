From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.polars: 1.42.1 -> 2.1.0
Date: Mon, 02 Nov 2026 00:23:29 +0000
Message-ID: <582022.patch.cef3652ad05f@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022/commits/cef3652ad05fcaa34e46955d9a851e7d462adf35
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/polars/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 2a66d91af752..34e652cf58c3 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -9,7 +9,6 @@
   pkg-config,
   pkgs, # zstd hidden by python3Packages.zstd
   pytestCheckHook,
-  pytest-codspeed ? null, # Not in Nixpkgs
   pytest-cov-stub,
   pytest-xdist,
   pytest-benchmark,
@@ -47,19 +46,19 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "polars";
-  version = "1.42.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pola-rs";
     repo = "polars";
     tag = "py-${finalAttrs.version}";
-    hash = "sha256-xHO+3mgwKvRRQZiAnThwkKFDvfe3ehkifBPINi101Ws=";
+    hash = "sha256-ZC1jP88FbteIRTTsVbCemfqeuNBwpCt2S/8Lmx6mLKE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-EHtQ5BzG6EFJD7e8NMajqNEXlAU/QyyIFLil1irfaqo=";
+    hash = "sha256-P9KaMG0QMYjbkZOufvmCTAr9FMnWQw+PyC3LgwCM6fk=";
   };
 
   requiredSystemFeatures = [ "big-parallel" ];
