From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.triton: 3.5.0 -> 3.5.1
Date: Tue, 18 Nov 2025 07:36:53 +0000
Message-ID: <462810.patch.1408d95270b6@nixpkgs.nixlore.dev>
In-Reply-To: <462810@nixpkgs.nixlore.dev>
References: <462810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462810/commits/1408d95270b6172dd88bee4f1be04844cbf96b8a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/triton-lang/triton/compare/v3.5.0...v3.5.1

Changelog: https://github.com/triton-lang/triton/releases/tag/v3.5.1
---
 pkgs/development/python-modules/triton/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 1ce10a4dcafd..1906e1c6f75b 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -43,7 +43,7 @@
 
 buildPythonPackage rec {
   pname = "triton";
-  version = "3.5.0";
+  version = "3.5.1";
   pyproject = true;
 
   # Remember to bump triton-llvm as well!
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     owner = "triton-lang";
     repo = "triton";
     tag = "v${version}";
-    hash = "sha256-F6T0n37Lbs+B7UHNYzoIQHjNNv3TcMtoXjNrT8ZUlxY=";
+    hash = "sha256-dyNRtS1qtU8C/iAf0Udt/1VgtKGSvng1+r2BtvT9RB4=";
   };
 
   patches = [
