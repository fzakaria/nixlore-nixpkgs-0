From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dsmr-parser: 1.11.2 -> 1.11.3
Date: Thu, 29 Oct 2026 23:56:14 +0000
Message-ID: <580730.patch.041c45d61b41@nixpkgs.nixlore.dev>
In-Reply-To: <580730@nixpkgs.nixlore.dev>
References: <580730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580730/commits/041c45d61b411781aac425a4809a30b798fdd3a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ndokter/dsmr_parser/compare/v1.11.2...v1.11.3

Changelog: https://github.com/ndokter/dsmr_parser/releases/tag/v1.11.3
---
 pkgs/development/python-modules/dsmr-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dsmr-parser/default.nix b/pkgs/development/python-modules/dsmr-parser/default.nix
index 1dd9f92d7f3a..b226f31e0ee2 100644
--- a/pkgs/development/python-modules/dsmr-parser/default.nix
+++ b/pkgs/development/python-modules/dsmr-parser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dsmr-parser";
-  version = "1.11.2";
+  version = "1.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndokter";
     repo = "dsmr_parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MIiJwCRIUSrmp+wfJrfCPW0JY22ATfA66uENgPySgCc=";
+    hash = "sha256-eL3kyfJY+/PKjWMoRj4dYLMd9AgNP/TUArZDmdBf0Fc=";
   };
 
   pythonRelaxDeps = [ "dlms_cosem" ];
