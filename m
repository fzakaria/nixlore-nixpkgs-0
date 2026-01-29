From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.fritzconnection: 1.15.0 -> 1.15.1
Date: Thu, 29 Jan 2026 21:17:02 +0000
Message-ID: <485141.patch.4c3fc5d920fb@nixpkgs.nixlore.dev>
In-Reply-To: <485141@nixpkgs.nixlore.dev>
References: <485141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485141/commits/4c3fc5d920fb0cd963077e67c36945ce24994f6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kbr/fritzconnection/compare/1.15.0...1.15.1

Changelog: https://fritzconnection.readthedocs.io/en/1.15.1/sources/version_history.html
---
 pkgs/development/python-modules/fritzconnection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index 86d4f0cf653f..9c61bfe9f182 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "fritzconnection";
-  version = "1.15.0";
+  version = "1.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kbr";
     repo = "fritzconnection";
     tag = version;
-    hash = "sha256-ulY+nh9CSnxrktTlFSXAWJALkS4GwP/3dRIG07jQCWs=";
+    hash = "sha256-J07zAXZxQc3TCfsjYcBhQdxsYwHabE9vdj3eMkWua54=";
   };
 
   build-system = [ setuptools ];
