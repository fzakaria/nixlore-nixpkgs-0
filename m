From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.fpdf2: add missing input
Date: Sun, 24 Aug 2025 08:27:22 +0000
Message-ID: <436401.patch.4f2529ac468a@nixpkgs.nixlore.dev>
In-Reply-To: <436401@nixpkgs.nixlore.dev>
References: <436401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436401/commits/4f2529ac468accc26a5b02fcbb45fd9c3ee13698
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fpdf2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
index f2c6bd602056..6ed3c3b46f90 100644
--- a/pkgs/development/python-modules/fpdf2/default.nix
+++ b/pkgs/development/python-modules/fpdf2/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   fonttools,
   lxml,
+  pikepdf,
   pillow,
   pytest-cov-stub,
   pytestCheckHook,
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     camelot
     lxml
+    pikepdf
     pytest-cov-stub
     pytestCheckHook
     qrcode
