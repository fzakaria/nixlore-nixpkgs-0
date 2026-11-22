From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-managementgroups: 1.1.0 -> 2.0.0
Date: Sun, 22 Nov 2026 10:46:33 +0000
Message-ID: <591693.patch.66e496477ced@nixpkgs.nixlore.dev>
In-Reply-To: <591693@nixpkgs.nixlore.dev>
References: <591693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591693/commits/66e496477cedb15716c93e08f3abb77720bc6801
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-managementgroups/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix b/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix
index 06b21e33ade7..4d41a6f3da46 100644
--- a/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-managementgroups";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_managementgroups";
     inherit (finalAttrs) version;
-    hash = "sha256-5hmbrxGIkLor2jXdqDqIhhwLG77xJjEbIOwS7tloGVE=";
+    hash = "sha256-AtAI+t/XYQsccFnjw6ijPe2u9LZUdJuBl4tDe68mTx0=";
   };
 
   build-system = [ setuptools ];
