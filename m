From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.fpdf2: 2.8.2 -> 2.8.3
Date: Thu, 17 Jul 2025 14:07:46 +0000
Message-ID: <426114.patch.283e62998aff@nixpkgs.nixlore.dev>
In-Reply-To: <426114@nixpkgs.nixlore.dev>
References: <426114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426114/commits/283e62998affc632887b1d8b9cdd9a20d30e0ada
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fpdf2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
index 55a223cc859a..571cd384a700 100644
--- a/pkgs/development/python-modules/fpdf2/default.nix
+++ b/pkgs/development/python-modules/fpdf2/default.nix
@@ -8,7 +8,7 @@
   defusedxml,
   pillow,
   fonttools,
-
+  pikepdf,
   pytestCheckHook,
   pytest-cov-stub,
   qrcode,
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "fpdf2";
-  version = "2.8.2";
+  version = "2.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "py-pdf";
     repo = "fpdf2";
     tag = version;
-    hash = "sha256-NfHMmyFT+ZpqfRc41DetbFXs/twr12XagOkk3nGhrYk=";
+    hash = "sha256-uLaVRseakLg7Q9QO4F6BM7vQIFeA44ry8cqDfas8oMA=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -39,6 +39,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pikepdf
     pytest-cov-stub
     qrcode
     camelot
