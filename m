From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.camel-converter: 6.0.0 -> 6.0.1
Date: Fri, 13 Nov 2026 20:45:49 +0000
Message-ID: <587828.patch.a4e07908fcdc@nixpkgs.nixlore.dev>
In-Reply-To: <587828@nixpkgs.nixlore.dev>
References: <587828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587828/commits/a4e07908fcdcce22e971f96f402a9abaee46e99f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sanders41/camel-converter/compare/v6.0.0...v6.0.1

Changelog: https://github.com/sanders41/camel-converter/releases/tag/v6.0.1
---
 pkgs/development/python-modules/camel-converter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/camel-converter/default.nix b/pkgs/development/python-modules/camel-converter/default.nix
index 697d4c503898..3b6c76b4542b 100644
--- a/pkgs/development/python-modules/camel-converter/default.nix
+++ b/pkgs/development/python-modules/camel-converter/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "camel-converter";
-  version = "6.0.0";
+  version = "6.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sanders41";
     repo = "camel-converter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZBZY6uIYbB7mIGyhyEW5H1ZgaqpjRJ+wkd+QOSsAFuc=";
+    hash = "sha256-XdJW1YzOEtLJQedc9tTcNZGhQoxv5B9r5YuvZDLpXuU=";
   };
 
   build-system = [ hatchling ];
