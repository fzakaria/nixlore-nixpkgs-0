From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alibabacloud-sas20181203: 12.1.0 -> 12.1.2
Date: Thu, 10 Dec 2026 08:01:38 +0000
Message-ID: <600221.patch.bf4385ad1865@nixpkgs.nixlore.dev>
In-Reply-To: <600221@nixpkgs.nixlore.dev>
References: <600221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600221/commits/bf4385ad186559e878f3ee3d2b5c64acfd355619
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index d70c4fa43b02..325d4d40959f 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "12.1.0";
+  version = "12.1.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-m/6/Ssk9AUdzMeczb+F46nUwSPUOdzquNxCoUvJSRF8=";
+    hash = "sha256-+IfO/D91QKHWmG+5yYUJox++u/8MLfmdWtZ3KQ6byVk=";
   };
 
   build-system = [ setuptools ];
