From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-cstruct: 4.7 -> 5.0.dev
Date: Fri, 24 Jul 2026 17:46:23 +0000
Message-ID: <545316.patch.7205e3eb5027@nixpkgs.nixlore.dev>
In-Reply-To: <545316@nixpkgs.nixlore.dev>
References: <545316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545316/commits/7205e3eb50276f839af6396ee64b152a08ffab9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-cstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-cstruct/default.nix b/pkgs/development/python-modules/dissect-cstruct/default.nix
index 955dfd829c71..1f9af0a8566d 100644
--- a/pkgs/development/python-modules/dissect-cstruct/default.nix
+++ b/pkgs/development/python-modules/dissect-cstruct/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-cstruct";
-  version = "4.7";
+  version = "5.0.dev";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.cstruct";
     tag = version;
-    hash = "sha256-eEaKGFpArg0p3+/I2dH3mQ+eNIVJ8KsUbRcw4Ecrl7g=";
+    hash = "sha256-hoyY7Yilcv0Xl1Gv/jr158A5Y3dSmZec5Zv+/BpDn+U=";
   };
 
   build-system = [
