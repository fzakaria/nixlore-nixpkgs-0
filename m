From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.probatio: 0.11.1 -> 0.11.4
Date: Mon, 31 Aug 2026 21:56:56 +0000
Message-ID: <558590.patch.7e8f368b835a@nixpkgs.nixlore.dev>
In-Reply-To: <558590@nixpkgs.nixlore.dev>
References: <558590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558590/commits/7e8f368b835a716c77006091af12b56be62cee64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/probatio/compare/v0.11.1...v0.11.4

Changelog: https://github.com/frenck/probatio/releases/tag/v0.11.4
---
 pkgs/development/python-modules/probatio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/probatio/default.nix b/pkgs/development/python-modules/probatio/default.nix
index 348c0fa4cbe3..24cbfc0e1a6b 100644
--- a/pkgs/development/python-modules/probatio/default.nix
+++ b/pkgs/development/python-modules/probatio/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "probatio";
-  version = "0.11.1";
+  version = "0.11.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "frenck";
     repo = "probatio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vYo6q/Rvy31iBC4n+d1mYrhKpBP/03ojthzB1PdvBEs=";
+    hash = "sha256-rYYYSoPsVtB3IFtetz/04YDhk7R2oHwm7NTgugK/1fc=";
   };
 
   build-system = [ hatchling ];
