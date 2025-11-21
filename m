From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cocotb: 2.0.0 -> 2.0.1
Date: Fri, 21 Nov 2025 00:14:38 +0000
Message-ID: <463594.patch.55f7df936720@nixpkgs.nixlore.dev>
In-Reply-To: <463594@nixpkgs.nixlore.dev>
References: <463594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463594/commits/55f7df93672031f73ee22b1ea6d503ce985e23fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cocotb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index 8df2b0f42f91..f69e6f81827c 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "cocotb";
-  version = "2.0.0";
+  version = "2.0.1";
   format = "setuptools";
 
   # pypi source doesn't include tests
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "cocotb";
     repo = "cocotb";
     tag = "v${version}";
-    hash = "sha256-BpshczKA83ZeytGDrHEg6IAbI5FxciAUnzwE10hgPC0=";
+    hash = "sha256-LXQNqFlvP+WBaDGWPs5+BXBtW2dhDu+v+7lR/AMG21M=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
