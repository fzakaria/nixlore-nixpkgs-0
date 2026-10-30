From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynobo: 1.9.0 -> 1.9.1
Date: Fri, 30 Oct 2026 09:06:51 +0000
Message-ID: <580883.patch.30d5796d0b2c@nixpkgs.nixlore.dev>
In-Reply-To: <580883@nixpkgs.nixlore.dev>
References: <580883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580883/commits/30d5796d0b2c7ab6eb002de2c2104edd5c1b0507
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/echoromeo/pynobo/compare/v1.9.0...v1.9.1

Changelog: https://github.com/echoromeo/pynobo/releases/tag/v1.9.1
---
 pkgs/development/python-modules/pynobo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynobo/default.nix b/pkgs/development/python-modules/pynobo/default.nix
index 84a5498e85bf..bbada24684bf 100644
--- a/pkgs/development/python-modules/pynobo/default.nix
+++ b/pkgs/development/python-modules/pynobo/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynobo";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "echoromeo";
     repo = "pynobo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7saIhGkcRkT+HATpnL+DcIWarZue7UCp1lTyfgzLfl8=";
+    hash = "sha256-MXJC8H8ACVtcccQzan6X1INSspBF7rU/K5rWe+TpzKQ=";
   };
 
   build-system = [ setuptools ];
