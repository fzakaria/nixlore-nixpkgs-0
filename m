From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.aio-wattwaechter: 1.1.0 -> 1.3.0
Date: Fri, 06 Nov 2026 01:24:04 +0000
Message-ID: <583840.patch.8e2320afdf3b@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/8e2320afdf3be713d041b7d849951b0304fa7fb3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SmartCircuits-GmbH/WattWaechter-PyPI/releases/tag/v1.3.0
---
 pkgs/development/python-modules/aio-wattwaechter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-wattwaechter/default.nix b/pkgs/development/python-modules/aio-wattwaechter/default.nix
index 466c8f726089..ae87c5a98eed 100644
--- a/pkgs/development/python-modules/aio-wattwaechter/default.nix
+++ b/pkgs/development/python-modules/aio-wattwaechter/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-wattwaechter";
-  version = "1.1.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SmartCircuits-GmbH";
     repo = "WattWaechter-PyPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hM2DGQBEUr1HYd0CDdjRdFA7+HKaF2kLVFrAWCjP+CU=";
+    hash = "sha256-jpLyBjgjtqFn9BNNOXs7cR4uk6y174HKjulYFf0sDj4=";
   };
 
   build-system = [ setuptools ];
