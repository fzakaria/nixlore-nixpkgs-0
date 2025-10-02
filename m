From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.autarco: 3.1.0 -> 3.2.0
Date: Thu, 02 Oct 2025 06:43:09 +0000
Message-ID: <447919.patch.cf0411a7a4a3@nixpkgs.nixlore.dev>
In-Reply-To: <447919@nixpkgs.nixlore.dev>
References: <447919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447919/commits/cf0411a7a4a36db9e00d77a1d304c9396ccbabad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klaasnicolaas/python-autarco/compare/v3.1.0...v3.2.0

Changelog: https://github.com/klaasnicolaas/python-autarco/releases/tag/v3.2.0
---
 pkgs/development/python-modules/autarco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autarco/default.nix b/pkgs/development/python-modules/autarco/default.nix
index 509a4667a705..54a4026785be 100644
--- a/pkgs/development/python-modules/autarco/default.nix
+++ b/pkgs/development/python-modules/autarco/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "autarco";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "klaasnicolaas";
     repo = "python-autarco";
     tag = "v${version}";
-    hash = "sha256-zSqIEtQucrrAFEY7pBJ14Cevq8xbcGOheEmEE7Jd4qk=";
+    hash = "sha256-+j7limAYKFj9DZjetXnaFKIolitRppU1QLFRB94DlgE=";
   };
 
   pythonRelaxDeps = [ "orjson" ];
