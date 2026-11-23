From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.stamina: 26.1.0 -> 26.2.0
Date: Mon, 23 Nov 2026 10:44:42 +0000
Message-ID: <592071.patch.3efc2bf2f5b5@nixpkgs.nixlore.dev>
In-Reply-To: <592071@nixpkgs.nixlore.dev>
References: <592071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592071/commits/3efc2bf2f5b58340c92f63ecc8c07fadac5d155b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stamina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stamina/default.nix b/pkgs/development/python-modules/stamina/default.nix
index 689e8fec4b0c..7465884a8436 100644
--- a/pkgs/development/python-modules/stamina/default.nix
+++ b/pkgs/development/python-modules/stamina/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "stamina";
-  version = "26.1.0";
+  version = "26.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "stamina";
     tag = version;
-    hash = "sha256-3cCaYAoWPriynITcMnWn1WndXP2gLro/0ba/87hrnIk=";
+    hash = "sha256-lwE9bxGPy/AI5uxPJ4DL3EuO43t2pOLJ5jZIg/8+31Y=";
   };
 
   build-system = [
