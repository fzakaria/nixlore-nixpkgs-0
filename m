From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-batch: 18.0.0 -> 20.0.0
Date: Wed, 18 Mar 2026 16:15:23 +0000
Message-ID: <501064.patch.10f1d63eb790@nixpkgs.nixlore.dev>
In-Reply-To: <501064@nixpkgs.nixlore.dev>
References: <501064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501064/commits/10f1d63eb790f59a39e3a11a7c350e81db1bdfc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-mgmt-batch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-batch/default.nix b/pkgs/development/python-modules/azure-mgmt-batch/default.nix
index 8f6cf7bd5525..700c4472ccee 100644
--- a/pkgs/development/python-modules/azure-mgmt-batch/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-batch/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-batch";
-  version = "18.0.0";
+  version = "20.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_batch";
     inherit version;
-    hash = "sha256-MF61H7P3OyCSfvR7O2+T6eMtyTmHbARflwvThsB7p5w=";
+    hash = "sha256-0WP6nGpJy+DfBQhIBHQF8B+tMKY0tMwKRPsfyV55Ygk=";
   };
 
   nativeBuildInputs = [ setuptools ];
