From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.aocd-example-parser: 2024.12.25 -> 2025.12.12
Date: Fri, 06 Feb 2026 16:13:52 +0000
Message-ID: <487673.patch.01f47c37bc07@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/01f47c37bc078e694258c84a388e655d9bda4de8
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wimglenn/aocd-example-parser/compare/c86bfc714d2f413965a46a2caf3483e823ea9ade...c86bfc714d2f413965a46a2caf3483e823ea9ade
---
 .../python-modules/aocd-example-parser/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aocd-example-parser/default.nix b/pkgs/development/python-modules/aocd-example-parser/default.nix
index d071b2ad303a..95bcae4cace3 100644
--- a/pkgs/development/python-modules/aocd-example-parser/default.nix
+++ b/pkgs/development/python-modules/aocd-example-parser/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage {
   pname = "aocd-example-parser";
-  version = "2024.12.25";
+  version = "2025.12.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wimglenn";
     repo = "aocd-example-parser";
-    rev = "c86bfc714d2f413965a46a2caf3483e823ea9ade";
-    hash = "sha256-1Le1jrLCFRJcUngoq5bt22gM1lpAMBNBRWjOl3yLlsw=";
+    rev = "6331ed538dcb25c6d9fd2ef679ccd361ea4ea0af";
+    hash = "sha256-RgTs17TxLhmexkWjPTWMcERVrmPkhMZfVL195JVToU0=";
   };
 
   build-system = [ flit-core ];
