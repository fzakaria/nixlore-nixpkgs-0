From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-calamine: 0.3.2 -> 0.4.0
Date: Fri, 15 Aug 2025 19:48:30 +0000
Message-ID: <434052.patch.55b7ea4f93ac@nixpkgs.nixlore.dev>
In-Reply-To: <434052@nixpkgs.nixlore.dev>
References: <434052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434052/commits/55b7ea4f93ac42c43aca3654185c60e5772eb4f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dimastbk/python-calamine/compare/refs/tags/v0.3.2...refs/tags/v0.4.0

Changelog: https://github.com/dimastbk/python-calamine/releases/tag/v0.4.0
---
 pkgs/development/python-modules/python-calamine/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-calamine/default.nix b/pkgs/development/python-modules/python-calamine/default.nix
index d3a5ad0552b3..4c859ff4683d 100644
--- a/pkgs/development/python-modules/python-calamine/default.nix
+++ b/pkgs/development/python-modules/python-calamine/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "python-calamine";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dimastbk";
     repo = "python-calamine";
     tag = "v${version}";
-    hash = "sha256-XNTG3Vo//cFvrl3/FXaVmO0PfwCXTauvOwIP0nsjlHg=";
+    hash = "sha256-qbme5P/oo7djoKbGFd+mVz6p4sHl1zejQI9wOarHzMA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-xqWtZV1gv2DfDF4Rf/HuyHPFPURbAaLlvY8AtdfjovY=";
+    hash = "sha256-8X6TDCxeDLHObJ+q/bEYTonHe0bgXMnBrIz3rKalfyk=";
   };
 
   buildInputs = [ libiconv ];
