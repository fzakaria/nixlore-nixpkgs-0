From: "Aubrey Taylor" <aubrey@hall.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cocotb: 1.9.2 -> 2.0.0
Date: Mon, 29 Sep 2025 18:49:30 +0000
Message-ID: <447267.patch.9a43d0f2bcd5@nixpkgs.nixlore.dev>
In-Reply-To: <447267@nixpkgs.nixlore.dev>
References: <447267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447267/commits/9a43d0f2bcd5a49c33ecbd7657318e2e5c61c07c
X-GitHub-Login: Sanae6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cocotb/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index a0503df66dc0..8df2b0f42f91 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "cocotb";
-  version = "1.9.2";
+  version = "2.0.0";
   format = "setuptools";
 
   # pypi source doesn't include tests
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "cocotb";
     repo = "cocotb";
     tag = "v${version}";
-    hash = "sha256-7KCo7g2I1rfm8QDHRm3ZKloHwjDIICnJCF8KhaFdvqY=";
+    hash = "sha256-BpshczKA83ZeytGDrHEg6IAbI5FxciAUnzwE10hgPC0=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
@@ -62,7 +62,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     export PATH=$out/bin:$PATH
-    mv cocotb cocotb.hidden
   '';
 
   pythonImportsCheck = [ "cocotb" ];
