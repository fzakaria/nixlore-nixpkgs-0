From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-cli: 1.0.0 -> 1.0.1
Date: Mon, 07 Dec 2026 00:12:09 +0000
Message-ID: <598517.patch.a73f7cc5283d@nixpkgs.nixlore.dev>
In-Reply-To: <598517@nixpkgs.nixlore.dev>
References: <598517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598517/commits/a73f7cc5283d6f65dacffd708dc3bfb65edea045
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/home-assistant-cli/compare/1.0.0...1.0.1

Changelog: https://github.com/home-assistant-ecosystem/home-assistant-cli/releases/tag/1.0.1
---
 pkgs/by-name/ho/home-assistant-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-assistant-cli/package.nix b/pkgs/by-name/ho/home-assistant-cli/package.nix
index a332a5e2eb80..1af695081b79 100644
--- a/pkgs/by-name/ho/home-assistant-cli/package.nix
+++ b/pkgs/by-name/ho/home-assistant-cli/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "homeassistant-cli";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "home-assistant-cli";
     tag = finalAttrs.version;
-    hash = "sha256-LF6JXELAP3Mvta3RuDUs4UiQ7ptNFh0vZmPh3ICJFRY=";
+    hash = "sha256-9INnEcDmskrHPCr+awtHmlM3Wc2iIHZqKZHDKFAwcvE=";
   };
 
   pythonRelaxDeps = true;
@@ -30,10 +30,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     jinja2
     jsonpath-ng
     netdisco
-    regex
+    packaging
     requests
     ruamel-yaml
     tabulate
+    zeroconf
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
