From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdfservices-sdk: 4.2.0 -> 4.3.0
Date: Sun, 16 Aug 2026 18:16:54 +0000
Message-ID: <553395.patch.8a2d397bd389@nixpkgs.nixlore.dev>
In-Reply-To: <553395@nixpkgs.nixlore.dev>
References: <553395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553395/commits/8a2d397bd389006eb705b66a646d92b25109ab75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdfservices-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdfservices-sdk/default.nix b/pkgs/development/python-modules/pdfservices-sdk/default.nix
index 243899696ff5..e517a08c24e3 100644
--- a/pkgs/development/python-modules/pdfservices-sdk/default.nix
+++ b/pkgs/development/python-modules/pdfservices-sdk/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pdfservices-sdk";
-  version = "4.2.0";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adobe";
     repo = "pdfservices-python-sdk";
     tag = "v${version}";
-    hash = "sha256-m2k+IS+M8UrdrpLnk2OwRolAVq73StMY1WnxzOujBIM=";
+    hash = "sha256-JH4NWtF5YWEKJ56kcw3sx4hZFEcSMN+PXIsDmOkSYQ4=";
   };
 
   pythonRelaxDeps = true;
