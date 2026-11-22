From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-web: 10.1.0 -> 11.0.1
Date: Sun, 22 Nov 2026 10:46:23 +0000
Message-ID: <591692.patch.eec3faa8b839@nixpkgs.nixlore.dev>
In-Reply-To: <591692@nixpkgs.nixlore.dev>
References: <591692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591692/commits/eec3faa8b83943bbaa64d19d9bc5e097b512c1bf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Azure/azure-sdk-for-python/blob/azure-mgmt-web_11.0.1/sdk/appservice/azure-mgmt-web/CHANGELOG.md
---
 pkgs/development/python-modules/azure-mgmt-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-web/default.nix b/pkgs/development/python-modules/azure-mgmt-web/default.nix
index a3264f919419..c91d71fb40a3 100644
--- a/pkgs/development/python-modules/azure-mgmt-web/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-web/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-web";
-  version = "10.1.0";
+  version = "11.0.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_web";
     inherit version;
-    hash = "sha256-JtNZS74bMFibcpIsNYVbxbdMFR8CJBR6YNGnUjSFkiY=";
+    hash = "sha256-HOjtf9aeHdTIIKKXZWQ+k5S1j0KLUBM2QT1RfAJ6FFk=";
   };
 
   build-system = [ setuptools ];
