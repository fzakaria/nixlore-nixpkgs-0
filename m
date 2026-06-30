From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-billing: 7.0.0 -> 8.0.0
Date: Tue, 30 Jun 2026 17:37:07 +0000
Message-ID: <537135.patch.e6613a59e5b8@nixpkgs.nixlore.dev>
In-Reply-To: <537135@nixpkgs.nixlore.dev>
References: <537135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537135/commits/e6613a59e5b820de6554bc97748352282550b44a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-billing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-billing/default.nix b/pkgs/development/python-modules/azure-mgmt-billing/default.nix
index 37a6b6f01df4..c0bd7088837c 100644
--- a/pkgs/development/python-modules/azure-mgmt-billing/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-billing/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-billing";
-  version = "7.0.0";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_billing";
     inherit version;
-    hash = "sha256-jgplxlEQtTpCk35b7WrgDvydYgaXLZa/1KdOgMhcLXs=";
+    hash = "sha256-j5AvIdJJPm/Fw8iU1SoHg/w0gPRYDjWUiVgDFvfO98Y=";
   };
 
   build-system = [ setuptools ];
