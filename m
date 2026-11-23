From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: 0.51.0 -> 0.51.1
Date: Mon, 23 Nov 2026 18:46:56 +0000
Message-ID: <592213.patch.b4a436c1842c@nixpkgs.nixlore.dev>
In-Reply-To: <592213@nixpkgs.nixlore.dev>
References: <592213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592213/commits/b4a436c1842cc849994470a39bdd6c1bd808b4a4
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://sw.kovidgoyal.net/kitty/changelog/#detailed-list-of-changes
Diff: https://github.com/kovidgoyal/kitty/compare/v0.51.0...v0.51.1
---
 pkgs/by-name/ki/kitty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 35392761c274..3c0ded4007ab 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -52,21 +52,21 @@
 with python3Packages;
 buildPythonApplication rec {
   pname = "kitty";
-  version = "0.51.0";
+  version = "0.51.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "kitty";
     tag = "v${version}";
-    hash = "sha256-JtjxZN7bm7mtvMb2mgb5Q3x3JqSmjKslRawmVhNZoWw=";
+    hash = "sha256-ioQlffhcAJUI78Y+wMfd5q9Uwn19ZeAq8V0qpzo4glA=";
   };
 
   goModules =
     (buildGo126Module {
       pname = "kitty-go-modules";
       inherit src version;
-      vendorHash = "sha256-nK+3w5iJwz7INdWm3q3dWcbRrKpyf7CmC0BRXdI0lFA=";
+      vendorHash = "sha256-fur8v4/MaorI7oPgzAUOD3TLIu2dNi3zZY60dL1gUoY=";
     }).goModules;
 
   buildInputs = [
