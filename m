From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: 2.0.1 -> 2.0.2
Date: Sat, 05 Dec 2026 01:30:41 +0000
Message-ID: <597752.patch.679265b5b657@nixpkgs.nixlore.dev>
In-Reply-To: <597752@nixpkgs.nixlore.dev>
References: <597752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597752/commits/679265b5b65795451e59341f773e04e23ca9836f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index bd229a389628..eb902d58109d 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -14,21 +14,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primp";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "primp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eGVmdW6Npi9tCxeMUhrL5GG3f0FgHo+9fA/+ivH2n1M=";
+    hash = "sha256-5vzI2BrYKHq6s/cG3KqLgZgBJuiCYDPNQyf3WM/+zaw=";
   };
 
   buildAndTestSubdir = "crates/primp-python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-V3m7q1Gvv62VIyfJqeeDLUyNUA1FEqgVW4GCQW1+86o=";
+    hash = "sha256-Rfe7diYEUy2unWj0v/tVOr9uLMzVXIejEsK3CcXhLQQ=";
   };
 
   nativeBuildInputs = [
