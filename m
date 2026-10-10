From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.camel-converter: 5.1.1 -> 6.0.0
Date: Sat, 10 Oct 2026 08:11:59 +0000
Message-ID: <572387.patch.f6816ebd4aec@nixpkgs.nixlore.dev>
In-Reply-To: <572387@nixpkgs.nixlore.dev>
References: <572387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572387/commits/f6816ebd4aecb7fcffa96d6bd41c0690458c37dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sanders41/camel-converter/compare/v5.1.1...v6.0.0

Changelog: https://github.com/sanders41/camel-converter/releases/tag/v6.0.0
---
 pkgs/development/python-modules/camel-converter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/camel-converter/default.nix b/pkgs/development/python-modules/camel-converter/default.nix
index 76e36968a7a3..697d4c503898 100644
--- a/pkgs/development/python-modules/camel-converter/default.nix
+++ b/pkgs/development/python-modules/camel-converter/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "camel-converter";
-  version = "5.1.1";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sanders41";
     repo = "camel-converter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JsNlXeik/u0OBgErUJK4Pc45WmW1QLsiIP3BaSP0maA=";
+    hash = "sha256-ZBZY6uIYbB7mIGyhyEW5H1ZgaqpjRJ+wkd+QOSsAFuc=";
   };
 
   build-system = [ hatchling ];
