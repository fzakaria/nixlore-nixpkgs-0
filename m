From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-sas20181203: 12.0.1 -> 12.1.0
Date: Sat, 05 Dec 2026 12:13:54 +0000
Message-ID: <597908.patch.dd2e5e8aade6@nixpkgs.nixlore.dev>
In-Reply-To: <597908@nixpkgs.nixlore.dev>
References: <597908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597908/commits/dd2e5e8aade61a655e57d9ceddf58b97924d5c45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index d734318f84f3..d70c4fa43b02 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "12.0.1";
+  version = "12.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-wSmm/w9VjnTRXHqd+OmwdJuby1FRfVD4tbUlaQ9P7vY=";
+    hash = "sha256-m/6/Ssk9AUdzMeczb+F46nUwSPUOdzquNxCoUvJSRF8=";
   };
 
   build-system = [ setuptools ];
