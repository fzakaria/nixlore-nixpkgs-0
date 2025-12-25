From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.fx2: 0.13 -> 0.14
Date: Thu, 25 Dec 2025 18:21:41 +0000
Message-ID: <474173.patch.83c0db25743c@nixpkgs.nixlore.dev>
In-Reply-To: <474173@nixpkgs.nixlore.dev>
References: <474173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474173/commits/83c0db25743cd3e43fa1164b7d4091eca6a6e539
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fx2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fx2/default.nix b/pkgs/development/python-modules/fx2/default.nix
index 5f040fbb4d3c..f308641a42ef 100644
--- a/pkgs/development/python-modules/fx2/default.nix
+++ b/pkgs/development/python-modules/fx2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "fx2";
-  version = "0.13";
+  version = "0.14";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "whitequark";
     repo = "libfx2";
     rev = "v${version}";
-    hash = "sha256-PtWxjT+97+EeNMN36zOT1+ost/w3lRRkaON3Cl3dpp4=";
+    hash = "sha256-uMgf1VL3yvkLUfRlBn9NKcerfHfcFg9yEgHGWmwyh8I=";
   };
 
   nativeBuildInputs = [
