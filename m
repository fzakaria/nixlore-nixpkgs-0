From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.elastic-transport_9: 9.2.1 -> 9.4.3
Date: Wed, 18 Nov 2026 09:40:31 +0000
Message-ID: <589852.patch.f7358bb46784@nixpkgs.nixlore.dev>
In-Reply-To: <589852@nixpkgs.nixlore.dev>
References: <589852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589852/commits/f7358bb46784f669e60b087d65483c3c8aae51ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elastic/elastic-transport-python/compare/v9.2.1...v9.4.3

Changelog: https://github.com/elastic/elastic-transport-python/releases/tag/v9.4.3
---
 pkgs/development/python-modules/elastic-transport/9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elastic-transport/9.nix b/pkgs/development/python-modules/elastic-transport/9.nix
index aac391b98cc6..ebe517d6df47 100644
--- a/pkgs/development/python-modules/elastic-transport/9.nix
+++ b/pkgs/development/python-modules/elastic-transport/9.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elastic-transport";
-  version = "9.2.1";
+  version = "9.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "elastic-transport-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bbqLpVRgWAaK27Uy0ch1f1Y2T0C+zFjqyH7TsuIdQUs=";
+    hash = "sha256-1f42rBLJH/buHop4BfnlbwpQBJ0D5FSDo4ltIrUN+xA=";
   };
 
   build-system = [ setuptools ];
