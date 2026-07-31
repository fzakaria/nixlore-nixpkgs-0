From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-automation: 1.0.1 -> 2.0.0
Date: Fri, 31 Jul 2026 20:44:20 +0000
Message-ID: <547895.patch.08e84c9bc441@nixpkgs.nixlore.dev>
In-Reply-To: <547895@nixpkgs.nixlore.dev>
References: <547895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547895/commits/08e84c9bc441981aedfb431a16a9533783b84fcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-automation/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-automation/default.nix b/pkgs/development/python-modules/azure-mgmt-automation/default.nix
index e69405790457..f1456fa1878b 100644
--- a/pkgs/development/python-modules/azure-mgmt-automation/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-automation/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-automation";
-  version = "1.0.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_automation";
     inherit (finalAttrs) version;
-    hash = "sha256-A/NYbg/gllws7cp5plM4CHKuYnwm6lNlpVuqTq1aeO8=";
+    hash = "sha256-nRVIwul58bj8PtUXc/yEo0BkVSAzU+f3v19A5YEQmRY=";
   };
 
   build-system = [ setuptools ];
