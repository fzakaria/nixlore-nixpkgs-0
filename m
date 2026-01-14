From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdoc: 15.0.4 -> 16.0.0
Date: Wed, 14 Jan 2026 00:44:09 +0000
Message-ID: <479886.patch.5a8aaa351288@nixpkgs.nixlore.dev>
In-Reply-To: <479886@nixpkgs.nixlore.dev>
References: <479886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479886/commits/5a8aaa351288ab94a4c1f9cf98055f190287baa3
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdoc/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
index b727df097ee3..f25dc9f1b358 100644
--- a/pkgs/development/python-modules/pdoc/default.nix
+++ b/pkgs/development/python-modules/pdoc/default.nix
@@ -10,11 +10,13 @@
   pytestCheckHook,
   hypothesis,
   nix-update-script,
+  markdown2,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "pdoc";
-  version = "15.0.4";
+  version = "16.0.0";
 
   pyproject = true;
 
@@ -22,7 +24,7 @@ buildPythonPackage rec {
     owner = "mitmproxy";
     repo = "pdoc";
     tag = "v${version}";
-    hash = "sha256-l0aaQbjxAMcTZZwDN6g8A7bjSsl6yP2FoAnwTYkKYH8=";
+    hash = "sha256-9amp6CWYIcniVfdlmPKYuRFR7B5JJtuMlOoDxpfvvJA=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +33,8 @@ buildPythonPackage rec {
     jinja2
     pygments
     markupsafe
+    markdown2
+    pydantic
   ];
 
   nativeCheckInputs = [
