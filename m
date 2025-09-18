From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-odoo: 1.7.0 -> 1.8.0
Date: Thu, 18 Sep 2025 23:46:52 +0000
Message-ID: <444167.patch.e11ed9925bf6@nixpkgs.nixlore.dev>
In-Reply-To: <444167@nixpkgs.nixlore.dev>
References: <444167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444167/commits/e11ed9925bf6c80b5088c03b28ee150f5519f9b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-odoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-odoo/default.nix b/pkgs/development/python-modules/click-odoo/default.nix
index 1b9232f00d5a..de686dabc69a 100644
--- a/pkgs/development/python-modules/click-odoo/default.nix
+++ b/pkgs/development/python-modules/click-odoo/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "click-odoo";
-  version = "1.7.0";
+  version = "1.8.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "acsone";
     repo = "click-odoo";
     tag = version;
-    hash = "sha256-lNhhaUTFbvUTkMpTZZmTSVjhh/I43l9AeWvx8YzB8OA=";
+    hash = "sha256-dUTAu02iSA0YvF/nQYOyb5gzbT8zMedXXwU7yONBrl4=";
   };
 
   build-system = [ setuptools-scm ];
