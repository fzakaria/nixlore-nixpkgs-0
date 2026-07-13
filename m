From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-appcontainers: 4.0.0 -> 5.1.0
Date: Mon, 13 Jul 2026 10:52:19 +0000
Message-ID: <541387.patch.4ca9d1c467b2@nixpkgs.nixlore.dev>
In-Reply-To: <541387@nixpkgs.nixlore.dev>
References: <541387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541387/commits/4ca9d1c467b28c80207aa3bd92c65fda7c50764e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-appcontainers/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
index cbcc673a3972..37d415c1e4ba 100644
--- a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "azure-mgmt-appcontainers";
-  version = "4.0.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_mgmt_appcontainers";
     inherit version;
-    hash = "sha256-FzETbKAWbF+8IaWM036nZ4fSCYnn+V3BKuYn768dw6U=";
+    hash = "sha256-0hiEOkknHMSkcJS9VD1JE3Hf2SVElqZ6NzWSJ2MeU8I=";
   };
 
   build-system = [ setuptools ];
