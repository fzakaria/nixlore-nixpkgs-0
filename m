From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-eventhub: 11.2.0 -> 12.0.0
Date: Sat, 01 Aug 2026 18:07:43 +0000
Message-ID: <548148.patch.eeafa95cd421@nixpkgs.nixlore.dev>
In-Reply-To: <548148@nixpkgs.nixlore.dev>
References: <548148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548148/commits/eeafa95cd421899eaa5020eba98800ac553c7399
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-eventhub/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-eventhub/default.nix b/pkgs/development/python-modules/azure-mgmt-eventhub/default.nix
index c54080e8759c..8d5c4714b8ce 100644
--- a/pkgs/development/python-modules/azure-mgmt-eventhub/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-eventhub/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-eventhub";
-  version = "11.2.0";
+  version = "12.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_eventhub";
     inherit version;
-    hash = "sha256-McR/GPc9LYM0XN5ZCVaOKIWMJUijWxDiMZS0dnqc5+M=";
+    hash = "sha256-hrHlqmTquqa3imeceRHxYtXcFjPzacceD2Qv+4iboZ8=";
   };
 
   build-system = [ setuptools ];
