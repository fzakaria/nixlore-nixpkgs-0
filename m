From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-automl: 2.20.1 -> 2.21.0
Date: Mon, 05 Oct 2026 01:03:08 +0000
Message-ID: <570339.patch.2f8311f602e5@nixpkgs.nixlore.dev>
In-Reply-To: <570339@nixpkgs.nixlore.dev>
References: <570339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570339/commits/2f8311f602e55ec886bff5ecb1cb73e22ba13106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-automl/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-automl/default.nix b/pkgs/development/python-modules/google-cloud-automl/default.nix
index e335357c393b..2e01520937cc 100644
--- a/pkgs/development/python-modules/google-cloud-automl/default.nix
+++ b/pkgs/development/python-modules/google-cloud-automl/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-automl";
-  version = "2.20.1";
+  version = "2.21.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_automl";
     inherit (finalAttrs) version;
-    hash = "sha256-PIZ21kxcBgQXcJL77jNzy04qfaNsfBYy6WNAhIN+Bk0=";
+    hash = "sha256-FJXJ8kQZTuPGnpPy+kieueD6L7U781u5CNV48wVKJiA=";
   };
 
   build-system = [ setuptools ];
