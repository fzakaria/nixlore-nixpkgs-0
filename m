From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.sphinx-pytest: 0.2.0 -> 0.3.0
Date: Thu, 15 Jan 2026 13:34:20 +0000
Message-ID: <480374.patch.673a8b2d968f@nixpkgs.nixlore.dev>
In-Reply-To: <480374@nixpkgs.nixlore.dev>
References: <480374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480374/commits/673a8b2d968f9a3a02958797d3440f5d22beb5b8
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-pytest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-pytest/default.nix b/pkgs/development/python-modules/sphinx-pytest/default.nix
index b94d899ac837..e1cd108eab30 100644
--- a/pkgs/development/python-modules/sphinx-pytest/default.nix
+++ b/pkgs/development/python-modules/sphinx-pytest/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "sphinx-pytest";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "chrisjsewell";
+    owner = "sphinx-extensions2";
     repo = "sphinx-pytest";
     tag = "v${version}";
-    hash = "sha256-oSBBt+hSMs4mvGqibQHoYHXr2j/bpsGOnIMfwfTfWKQ=";
+    hash = "sha256-z71IrUr3e2oAPeZMjUBwMwy2SkoAA3oxtK4+iR9vLEc=";
   };
 
   nativeBuildInputs = [ flit-core ];
