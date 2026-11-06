From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymodbus: 3.16.1 -> 3.16.2
Date: Fri, 06 Nov 2026 09:35:08 +0000
Message-ID: <583941.patch.bd2e8b7847a1@nixpkgs.nixlore.dev>
In-Reply-To: <583941@nixpkgs.nixlore.dev>
References: <583941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583941/commits/bd2e8b7847a146a7bfb4652975c54cc2fc50dd72
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymodbus-dev/pymodbus/compare/v3.16.1...v3.16.2

Changelog: https://github.com/pymodbus-dev/pymodbus/releases/tag/v3.16.2
---
 pkgs/development/python-modules/pymodbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymodbus/default.nix b/pkgs/development/python-modules/pymodbus/default.nix
index 8ec087572cd5..cc8b7cf12eda 100644
--- a/pkgs/development/python-modules/pymodbus/default.nix
+++ b/pkgs/development/python-modules/pymodbus/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymodbus";
-  version = "3.16.1";
+  version = "3.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymodbus-dev";
     repo = "pymodbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mo3DvhDm+gvtylB1073PqxD8Trfb7AeHR0lXz8ap2FE=";
+    hash = "sha256-m8d4/zlexTPAHpjXmXi5FN5buWMzm+sHoLC4tZ5ro/U=";
   };
 
   __darwinAllowLocalNetworking = true;
