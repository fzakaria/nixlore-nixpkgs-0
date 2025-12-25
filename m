From: "Kirk Matt" <kirkmatt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: 0.4.4 -> 0.4.5
Date: Thu, 25 Dec 2025 16:11:56 +0000
Message-ID: <474140.patch.ded41dff8eae@nixpkgs.nixlore.dev>
In-Reply-To: <474140@nixpkgs.nixlore.dev>
References: <474140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474140/commits/ded41dff8eaec162966e48fd45b2741d0d718328
X-GitHub-Login: Th0ught09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pytr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
index d88367975117..f7eb33198865 100644
--- a/pkgs/by-name/py/pytr/package.nix
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pytr";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytr-org";
     repo = "pytr";
     tag = "v${version}";
-    hash = "sha256-MWT0BrtzY7+/VXGT73Zmvlg761ppckYNb+w/rKnOyyI=";
+    hash = "sha256-VfNoovNGvu1tNbYYiIX8KTOfll0WrHxJsLk/Yoyhu6s=";
   };
 
   build-system = with python3Packages; [
