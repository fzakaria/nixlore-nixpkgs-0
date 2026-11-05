From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyblu: 2.1.0 -> 2.2.0
Date: Thu, 05 Nov 2026 00:53:26 +0000
Message-ID: <583408.patch.38094442b72f@nixpkgs.nixlore.dev>
In-Reply-To: <583408@nixpkgs.nixlore.dev>
References: <583408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583408/commits/38094442b72ffb8b708e5e5892294df5c686ba10
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LouisChrist/pyblu/compare/v2.1.0...v2.2.0

Changelog: https://github.com/LouisChrist/pyblu/releases/tag/v2.2.0
---
 pkgs/development/python-modules/pyblu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index f7037ef999ac..df47f3aa584f 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     tag = "v${version}";
-    hash = "sha256-5vVdCrvBCLbLlXR2iDtVR6JuJcFYQnuaJMKeor5HvBI=";
+    hash = "sha256-x9YFXWYUMYLrSNI4afcELdCqETaZggHUnufAXDgrr3I=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
@@ -43,6 +43,7 @@ buildPythonPackage rec {
     # all tests fail with:
     #  aiohttp.client_exceptions.ClientConnectorDNSError: Cannot connect to host node:11000 ssl:default [Could not contact DNS servers]
     "tests/test_player.py"
+    "tests/test_settings.py"
   ];
 
   meta = {
