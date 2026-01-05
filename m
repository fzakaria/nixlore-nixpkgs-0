From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] python3Packages.spherogram: 2.3 -> 2.4.1
Date: Mon, 05 Jan 2026 23:19:16 +0000
Message-ID: <477313.patch.f242b99ce753@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/f242b99ce753400a94010b94024f2f600fa10452
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spherogram/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spherogram/default.nix b/pkgs/development/python-modules/spherogram/default.nix
index 0c927931e6f2..a750664ab817 100644
--- a/pkgs/development/python-modules/spherogram/default.nix
+++ b/pkgs/development/python-modules/spherogram/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "spherogram";
-  version = "2.3";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "3-manifolds";
     repo = "spherogram";
     tag = "${version}_as_released";
-    hash = "sha256-uqc+3xS4xulXR0tZlNuyC5Zz5OztR6c4PZWpsvU+4Pw=";
+    hash = "sha256-zQoNuy2rj02GAuRNDufMwA/wQ4U8ZeIADb8LpIvMFOY=";
   };
 
   build-system = [
