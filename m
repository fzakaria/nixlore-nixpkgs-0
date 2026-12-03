From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydelijn: 2.0.1 -> 2.1.0
Date: Thu, 03 Dec 2026 08:37:15 +0000
Message-ID: <596983.patch.07614da293a4@nixpkgs.nixlore.dev>
In-Reply-To: <596983@nixpkgs.nixlore.dev>
References: <596983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596983/commits/07614da293a4ba22350e3d48ecfcbc0b3d7c418b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bollewolle/pydelijn/compare/v2.0.1...v2.1.0

Changelog: https://github.com/bollewolle/pydelijn/releases/tag/v2.1.0
---
 pkgs/development/python-modules/pydelijn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydelijn/default.nix b/pkgs/development/python-modules/pydelijn/default.nix
index 7fc0815952d1..7ec8d3ede1c7 100644
--- a/pkgs/development/python-modules/pydelijn/default.nix
+++ b/pkgs/development/python-modules/pydelijn/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydelijn";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bollewolle";
     repo = "pydelijn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-13BMHMdjnTrGGdVrrKT3zlDgiC1V7qXiD2XCX4PT+WY=";
+    hash = "sha256-k4Q4kJ2HHIRHbOVuFMk9YhimlBaPpNTSWwm+vGh1sdA=";
   };
 
   build-system = [ setuptools ];
